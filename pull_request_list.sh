
API="https://api.github.com"

REPO_OWNER="$1"
REPO_NAME="$2"

TOKEN="$token"


function github_api_get {
	local endpoint="$1"
	local url="${API}"/"$endpoint"

	curl -s  \
		-H "Authorization: Bearer ${TOKEN} " \
		"${url}"

	}
function pull_request_list {

	        local endpoint="repos/"${REPO_OWNER}"/"${REPO_NAME}"/pulls?state=all"
		        list=$(github_api_get "${endpoint}")

			        if [[ -n "$list" ]]; then
					                echo "$list"

							        else
									                echo "No pull request found"
											        fi
											}

										pull_request_list

