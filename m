Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317165;
	b=RZipoFxUwRGUIKL3Q6k4hAujOL4mzdBSDKK+rA9k9Uq3I7MW6FB0NOqxs7GGKNh739Eu
	 zgZWoAiXQSwD6cfXVFH4OCl2/k5wjBxhMc1kx/fQOm1gL6O759DI63WDJs2zF9D/JLQ0W
	 HSrI0GbMiJ+1DJomWKxC8JBvQdm0DLeL5qr47eiBCHZWu+hauk5roCGZIZglwW1XKObTm
	 3hNZEZOwTBMLr7pdjoxfDdWsBuOruyQcXTGMLxUSTSePyemftZqhFunp01imK18KUwzNc
	 32RzHgXkNXqzmcL/qnwBUEav8C2GtEX7H9r6jQH6SlibqQp05ckzE6CoHjiAv95kS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317165;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:DKIM-Signature;
	bh=4ipmU5FgwEc3mJd77OWF3RqnNqqdOdoNBWIkWijQYnA=;
	b=aUxr69bXEEmbIJqo7ui8BHeydbDomEF5hUoWkZ9dEorccxjNM/9G9fLdd3U576XZC11y
	 USTbRuv3MgjFNfTty3SgrHA+3y9lA07F1KrvfLNBHoXncXiJNp8+sUoYoVWmHjDDk0AwQ
	 fo6ezpoWQW1OpLtDgbBmDcJ6UjuZyJa6iJHJn8XyQFNECdMQCTiaZ9xNrzPogHAMnIgXN
	 cRGpSU1nLZ0BN19cBl5FqMqucrZvrFbZ51Ssbv0n6+MsBFe0nyc1laAmmFzvtMSy2z/Z7
	 /Wf+2Au8EyZ0c1KaxH7myWqTTNHStAgCCRqNxPufJdxVmqqBeSsjSgmMVsLGHThIA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=j6Uxomdw;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 5E9B2606A332
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9B2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=j6Uxomdw
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <john.johansen@canonical.com>, <georgia.garcia@canonical.com>
CC: <apparmor@lists.ubuntu.com>, <linux-security-module@vger.kernel.org>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>, Yili Zhang
	<zhangyili01@baidu.com>
Subject: [PATCH] apparmor: fix out of bounds read in unix mediation for short addresses
Date: Tue, 15 Dec 2026 14:45:47 +0800
Message-ID: <20261215064547.75938-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc7.internal.baidu.com (172.31.50.51) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797317159;
	bh=4ipmU5FgwEc3mJd77OWF3RqnNqqdOdoNBWIkWijQYnA=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=j6UxomdwRnBEwHTfss2cLYzS4Hu3sNYcauWAgMFmEm+q58LG3sCERyI1RyDMCYS7W
	 AX7OONQ6ZzsFbiQHnHPkuxOcoZ/KafhqoHdi6isQlpNRjhp+yw1Jayk1fqXqiFiqjA
	 IumxTfWSmfZYG3dtCAwsRwZfX3znS0JioMvQfTztd3bV2EEAHcWdfIQ4Yb2nc2coq6
	 bhjWfhYPe2h6UAFrbNXOv0qv+nLSNu3Ku1xwzCg9vRg/2+DKzYaOuvFDicXvJk/6K4
	 pQWm+C3Bh0voiWxl5cVNQ7k/4KD2tkiSLr1nz7uVkKK2BEAgtBbBDgC952A6n2cJFJ
	 5mfPomDyLfS8A==

The bind() LSM hook is invoked with the user supplied sockaddr and
addrlen before unix_validate_addr() rejects addresses shorter than
offsetof(struct sockaddr_un, sun_path) + 1, so an addrlen of 0 or 1
reaches AppArmor unchanged.

match_addr() passes unix_addr_len(addrlen), which is negative for such
an addrlen, to aa_dfa_match_len(), whose match loop

	for (; len; len--)

only stops when len reaches 0, so it walks *str++ past the on-stack
sockaddr_storage and off the end of the task's 16K vmap kernel stack
until it faults on the stack guard page.

Any process confined by a profile that mediates AF_UNIX can
trigger this with a single bind(fd, &sunaddr, 1), as seen on an
Ubuntu 6.8.0-124 system:

  BUG: unable to handle page fault for address: ffffd41daf820000
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  RIP: 0010:aa_dfa_match_len+0xe5/0x150
  Call Trace:
   match_to_local+0x6a/0x100
   profile_bind_perm+0x1ad/0x1d0
   aa_unix_bind_perm+0x6d/0x110
   apparmor_socket_bind+0x4f/0x80
   security_socket_bind+0x3c/0x70
   __sys_bind+0xe6/0x110

Fix this by treating a zero or negative sun_path length as an
anonymous address, like is_unix_addr_anon() and audit_unix_addr()
already do, and by changing the match loop condition to len > 0.
The latter also covers the apparmorfs profile query interface,
which passes match_len - 1 to the file dfa and can be called with
match_len == 0.

The short bind() then fails with EINVAL from unix_validate_addr(),
the same as for a profile without unix rules.

Fixes: c05e705812d1 ("apparmor: add fine grained af_unix mediation")
Signed-off-by: Yili Zhang <zhangyili01@baidu.com>
---
 security/apparmor/af_unix.c | 7 ++++---
 security/apparmor/match.c   | 4 ++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/security/apparmor/af_unix.c b/security/apparmor/af_unix.c
index 58c638830afc..6d355fa15738 100644
--- a/security/apparmor/af_unix.c
+++ b/security/apparmor/af_unix.c
@@ -70,10 +70,11 @@ static int unix_fs_perm(const char *op, u32 mask, const struct cred *subj_cred,
 static aa_state_t match_addr(const struct aa_dfa *dfa, aa_state_t state,
 			     struct sockaddr_un *addr, int addrlen)
 {
-	if (addr)
+	int len = unix_addr_len(addrlen);
+
+	if (addr && len > 0)
 		/* include leading \0 */
-		state = aa_dfa_match_len(dfa, state, addr->sun_path,
-					 unix_addr_len(addrlen));
+		state = aa_dfa_match_len(dfa, state, addr->sun_path, len);
 	else
 		state = aa_dfa_match_len(dfa, state, ANONYMOUS_ADDR, 1);
 	/* todo: could change to out of band for cleaner separation */
diff --git a/security/apparmor/match.c b/security/apparmor/match.c
index cf3b35a6b1cd..714ccb6c55a6 100644
--- a/security/apparmor/match.c
+++ b/security/apparmor/match.c
@@ -486,7 +486,7 @@ aa_state_t aa_dfa_match_len(const struct aa_dfa *dfa, aa_state_t start,
 	if (dfa->tables[YYTD_ID_EC]) {
 		/* Equivalence class table defined */
 		u8 *equiv = EQUIV_TABLE(dfa);
-		for (; len; len--) {
+		for (; len > 0; len--) {
 			u8 c = equiv[(u8) *str];
 
 			match_char(state, def, base, next, check, c);
@@ -494,7 +494,7 @@ aa_state_t aa_dfa_match_len(const struct aa_dfa *dfa, aa_state_t start,
 		}
 	} else {
 		/* default is direct to next state */
-		for (; len; len--) {
+		for (; len > 0; len--) {
 			match_char(state, def, base, next, check, (u8) *str);
 			str++;
 		}
-- 
2.27.0

