# API Summary

## What is a REST API?
(2-3 sentences apne words mein. Hint: client aur server ke beech baat karne ka tareeka,
HTTP ke through, URL par request bhejte hain aur data aksar JSON mein wapas milta hai.)

## HTTP Status Codes Observed
- **200:** (kya matlab hai, tumne kaha dekha)
- **404:** (kya matlab hai, tumne kaha dekha)

## jq Filter Used
Command:
    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

Explanation:
- `jq` : (ye kya karta hai)
- `{ ... }` : (naya object banata hai)
- `name:.name` : (naya key `name`, value original JSON ke `.name` se)
- `repos:.public_repos` : ...
- `followers:.followers` : ...
- `joined:.created_at` : ...
