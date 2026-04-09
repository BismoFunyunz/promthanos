#!/bin/bash
CONFIRMATION=""
RESULT=1

paws(){
  echo
  read -n1 -r -s -p "Press any key to continue"
}

confirm_with_user_with_default() {
   DEFAULT_ANSWER="$2"

   if [[ "$DEFAULT_ANSWER" = "Y" ]]; then
     CONFIRMATION_QUESTION="$1 (Y/n) :"
   else
     DEFAULT_ANSWER="N"
     CONFIRMATION_QUESTION="$1 (y/N) :"
   fi

   read -p "$CONFIRMATION_QUESTION" CONFIRMATION

   # user enters no value, then set CONFIRMATION to the current default answer
   if [[ -z "$CONFIRMATION" ]] ;then
     CONFIRMATION="$DEFAULT_ANSWER"
   fi
}


CURR_CLUSTER=`kubectl config current-context`
echo
echo "Install Prometheus Operatr CRD's on cluster: $CURR_CLUSTER"
echo
confirm_with_user_with_default "OK to proceed" "N"
if [[ "$CONFIRMATION" != "Y" ]] && [[ "$CONFIRMATION" != "y" ]]; then
  echo
  echo "exiting at your request"
  echo
  exit 1
fi
#
# install the CRDS
for filename in crd*.yaml; do
   echo "installing $filename" 
   kubectl apply -f "$filename" --server-side
done