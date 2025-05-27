

key_pair_id = ENV['CLOUDFRONT_KEY_PAIR_ID']
private_key_path = ENV['CLOUDFRONT_PRIVATE_KEY_PATH']
cloudfront_url = ENV['CLOUDFRONT_URL']
file_path = "/live_recordings/2025-05-22%2019-09-39.mp4"

signed_url = CloudfrontUrlSigner.new.signed_url(file_path)

puts signed_url

# https://d1i59qic3qp3p2.cloudfront.net/live_recordings/2025-05-22%2019-09-39.mp4?Expires=1748336299&Signature=WlGcGX6K8cLrn31pkKdCr9GrIYJJVSlVODGv3ZQaEL6imru1MSvDxrwfDA-pOVt73Kq5IeKPx6PcIK1THFe16Gm~XMqhNMFmMiM~ROFIPVomr3QUMVCKe9pXE-bfngby7lF-e-QeeRuJOt-ZevV-fBgtzLN1hewdQjQVRWTZ~fRqxVpwjtnfJ1rsOPChwZFghj52BnXUKQV282XIub8f5pt~IJIFARU4DVC-sbvZXn6tUwNuRd2eifWfoGlq6y1FConYJLN4oPrBUk8Q2Ps~jw1G7pFaBz-npFLkPbYxbFrmjJs2C2zsK3JXRkVkZOMvLGArNw1vKUmyeh0JUi-WPw__&Key-Pair-Id=KUPAZIOD8ZYGT


# https://d1i59qic3qp3p2.cloudfront.net/live_recordings/2025-05-22%2019-09-39.mp4?Expires=1748336031&Signature=Xlm19ily9r0tKg8xAdWR3Z7Eb4Yc9nqXHXdi7NVNwGDQ08Bgi0ToGNqqMOHlVnVZYef6mHI9TVan5RBD9PDapNNggoKOvK6ycBDS1uvFJx3C7pxgvDNpVJxL3mzstfFqp31eKW5Qt8-ieRge8-SWaL1qH-62JuqwtBUiJ~46EJURo3oirQg5S-0WKWOvJAWZWNj0ZIJ8mk-BRioRzShH4ffvqkfF4qfoNqaAOaf0EMIacxex8DUUD~EUaSbjghAF7G82-5SnzvJ0D5~ny1BCS3RbKyyEt8GapcCljYXrW07e8UJZUwGdo7cUu6iJkO6Wd4ENPp9tOC1YwKQStaaXww__&Key-Pair-Id=KUPAZIOD8ZYGT





# # db/seeds.rb
# vod_file_path = "/live_recordings/2025-05-22%2019-09-39.mp4"
# signed_url = CloudfrontUrlSigner.new.signed_url(vod_file_path)

# Video.create!(
#   title: "Recorded Match",
#   description: "VOD from IVS",
#   kind: :vod,
#   playback_url: signed_url
# )
