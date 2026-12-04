Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410276;
	b=qk3yiDK7pdYh52SiZ4YujJDCS3ZSJYuS2qtad0DOyvrHwAH118flhhqo33v9vQiR2RwF
	 t1W9dtW9pV1Wwnwy0GpReE8bjBitlVrkKQkLs8pVAW/RlozX6q54dpd6S7/U4lfOcnDD2
	 I54NeZNryBvWX1QJ8zf9Lej/SR8OZ7vwm0RxoObFqMdakC9WwgxGBpcw6XgV1GuxcdDtz
	 EFpYGb2P7pUBcQeURfyvPcA80gwD4NEkJA34XOuo6b8u7yV+kEcdJcbEbSF3lCD+gXCWm
	 Wje7oyPmLuKdu7NeVYzlpv+n+zI43HfmaqoMgMYTcZB2+klC22rPAglcxN8beoTaQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHxG5YFNtnid9qIxd8SBhxatlhJP1Rr7jw0lfnb9a5g=;
	b=b4SX9XJieB/Y3PLtXv2oWmrMBg0g6e67XMp6orZrzYZMaPGhHHNZfnCqVUU4KQh17sHv
	 fUNzWB/wLNcmOmFgwilYTTWF2Fb7lV4Ig9YfdTRHeiKBzmwpQUGAoM1fh2M6K+qZw4KuN
	 cwN47I1YV3els4k4xvJnI8uRhJRQp1qqPkbVBscXOeFx2KC5aV3NECtOshWmFnh1UP2Go
	 cV9f1COg/3mEOjFEFsTRKDXCgTPH7LfUMxWZqi1T6J0n/tTaQXTViIUp7umbRzx3JvbLr
	 KYWHqJcDlzXcwfXCEZihbBAkWSbAR85a/txt2AqgnNgNlBZwB8Kf/5rYHddJyxGeOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVA6G3wt;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E41606A32C
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 18:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E41606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVA6G3wt
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so383697eec.1
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 10:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410275; x=1797015075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHxG5YFNtnid9qIxd8SBhxatlhJP1Rr7jw0lfnb9a5g=;
        b=sVA6G3wtdVhks53XDqZloXbIrRv2QirEx3/FYEdmMzykiNyNCQvxSlhdJ3usnBliuZ
         09UHyxn7YRyiCcMAvJ3jtKvk0iZeLWlVNJxRPj1KhW7qjTvypckTmWE/OYSlTWcO1XdQ
         bobGhu2qCUXKF0LhoMBgLT4kuUTlX16EsWc81q1V2efZ1Jwand3mQ/8XN40MuKMMRl/x
         qO4DhdI9Pk1Vbw4viMIWJZpxEmDvsjAgJuxx6BgWhUg+bnXy/LA0ZkPsOUV99IhpICBg
         MDLzLLeh/epJqLNrzVVdk1FEicZ7MF55hOBMiXpm0fG3u1Rdno3mL38Uw0dG0eYG8fEP
         XZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410275; x=1797015075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHxG5YFNtnid9qIxd8SBhxatlhJP1Rr7jw0lfnb9a5g=;
        b=1RtVm00nET04DeI64ctWtQ+YdMOuozVF7LJvsHSTeB28sRQMqev5hWB9+KGiUG8JvZ
         JMJVtK0R9vqLm7u/pI9INoE3ymtKrhdUufWr6gkuZTy9gHYf8TPvNz5CBN3jIv/f/p7K
         vNQ8jfWUTXaqdNDYcFwlUbasqGlrhmLAzcMpY6BqeYKf45fv3sPrefs2JL0ZdNweNLrH
         zSNg/4l7Rcq5pXAqRcJckQ0mJrfQsEh2xuRvMrbPYtpHF0wzcBRoE64lLU8325FDNEMx
         hRfbWmJQz3o6cesjzQCJZJTJ/1b/g1pDi2x1r/Iy5g6GShxWA044816fcrnWHLN+bcQj
         pKdg==
X-Forwarded-Encrypted: i=1; AL+hErF+AuW1TNXpB/HvpENyLhHWYUPxgIekBR5t8tUkdAcD2AnemxqkKz+HXqBpCsH0RewsBR+RN03ygJFJRYip4dJwHqLTEFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2dURoIsfvw1PI3zlHQbtjyQsBhf6TbwtcuP8vteI/79pqtRbX
	ssuNnIlgM7TGz0PSa9yXrr9JZSDbgaPl0m3GoQfIZRVEv3p1RkxWGfbl
X-Gm-Gg: AZFdTZe2GIxTJx6gM5aw2MfYL8l+PU1Dke57nVtfr0aEHy+2hPcvvp7L9xyAHXd1P4Q
	JIZBhWa6oC0v+XzcKYjS6EPTkyymCARwYDFESxLFJBmJL5ZbA+ZdC/xVu9R97WVnzhk0ygJTMQV
	yxIBW0qWRY/dotv1b4fKJVxzYg/ZP8vm+vXgMF86mXYuEyxS5Zqi70VqUbRNJ9oR7kW1MHLflBi
	0RPL7Vsy60wBYswyzaaT3Ka3CfsGufWG6Ftp0aS6pfMMsrbL+Dona8XbRFfpYaO1gweL6a+Q2Xa
	pNHhdmaAD2txgMFHuDEHuOYVN6Jp6Lr1PUq2KtpbcxN6VZwx4+oDM2CDg8ZOjnsMicKA+NIGspQ
	9zgO4S0dn4OsBMpHXgtd8hiAoo56nQRoTiovHAG//t40GL57TqnpsLSxzoEb6SUptLWjuzY8eQn
	H7nsjBgc/c+P1LipmuKNHpO2wcUBhhAD8phPoUyswF9wJy6xBjHoHA3p8aSgKK7HHzWw1TTBRqX
	ReH7y/+qbIe6Z70zt5Nu8Slvmo9IzGUIBb/gba4m/EjWHKIym5MwVc7WMe12I4eZgYT+ggMa6pQ
	to2RPGa2qY4hcmk1I+G4ATAY1YLHg0Nc875CrE+Sw/4rXi9z0aFgJ9ELemqSPrKiUw4=
X-Received: by 2002:a05:693c:63cf:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-3875217d870mr2527075eec.32.1796410275294;
        Fri, 04 Dec 2026 10:51:15 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm11182413eec.3.2026.12.04.10.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:51:14 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] smack: Hold rcu_read_lock() for the IPv6 host label lookups
Date: Fri,  4 Dec 2026 10:51:12 -0800
Message-Id: <20261204185112.1687982-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

smack_ipv6host_label() walks smk_net6addr_list with
list_for_each_entry_rcu(), and its comment says that the caller must
hold the RCU read lock. The IPv4 lookups do this: smk_ipv4_check() and
smack_inet_conn_request() take rcu_read_lock() around
smack_ipv4host_label(). The IPv6 lookups in process context do not:
smack_socket_connect() and smack_socket_sendmsg() call it directly with
SMACK_IPV6_SECMARK_LABELING, and smk_ipv6_port_check() calls it from the
same two hooks with SMACK_IPV6_PORT_LABELING. Only the receive path,
smack_socket_sock_rcv_skb(), runs inside an RCU read-side section.

smk_write_net6addr() adds entries with list_add_rcu() while these
lookups run. Entries and labels are never freed, so this is not a
use-after-free. But the walk is outside any reader section, and with
CONFIG_PROVE_RCU_LIST an IPv6 connect() warns:

  WARNING: suspicious RCU usage
  security/smack/smack_lsm.c:2590 RCU-list traversed in non-reader section!!
  ...
  Call Trace:
   lockdep_rcu_suspicious+0x11a/0x160
   smack_ipv6host_label+0x71/0x110
   smk_ipv6_port_check+0x63/0x530
   security_socket_connect+0x27/0x60
   __sys_connect+0xc0/0x140

Take rcu_read_lock() around the lookups. The returned smack_known is
never freed, so it can be used after the unlock, as
smack_inet_conn_request() already does.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 21abb1ec414c ("Smack: IPv6 host labeling")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). smack_lsm.o builds without warnings in both the
    SMACK_IPV6_PORT_LABELING and SMACK_IPV6_SECMARK_LABELING variants.
    Booted next-20261116 in QEMU with CONFIG_PROVE_RCU_LIST and
    lsm=landlock,lockdown,yama,smack. Without the patch, sshd's IPv6
    connect() at boot gives the warning above. With the patch, a UDP
    connect() to 2001:db8::1 gives no warning, and /proc/lockdep_stats
    still shows debug_locks: 1 afterwards. The SECMARK and sendmsg() paths
    were compiled but not run.
    
    The same kernel also warns at three other Smack list walks that this
    patch does not touch: smk_copy_rules() from smack_cred_prepare(),
    smk_access_entry() from smk_tskacc(), and smk_find_entry() from
    smack_sb_eat_lsm_opts(). Those lists are also never freed. I left them
    out to keep this patch to the IPv6 lookups that the comment covers.

 security/smack/smack_lsm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
index 2192cdcabfe2..ab124cd3a843 100644
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -2861,6 +2861,7 @@ static int smk_ipv6_port_check(struct sock *sk, struct sockaddr_in6 *address,
 	unsigned short port;
 	struct smack_known *object;
 
+	rcu_read_lock();
 	if (act == SMK_RECEIVING) {
 		skp = smack_ipv6host_label(address);
 		object = ssp->smk_in;
@@ -2868,6 +2869,7 @@ static int smk_ipv6_port_check(struct sock *sk, struct sockaddr_in6 *address,
 		skp = ssp->smk_out;
 		object = smack_ipv6host_label(address);
 	}
+	rcu_read_unlock();
 
 	/*
 	 * The other end is a single label host.
@@ -3095,8 +3097,11 @@ static int smack_socket_connect(struct socket *sock, struct sockaddr *sap,
 
 		if (addrlen < SIN6_LEN_RFC2133)
 			return 0;
-		if (__is_defined(SMACK_IPV6_SECMARK_LABELING))
+		if (__is_defined(SMACK_IPV6_SECMARK_LABELING)) {
+			rcu_read_lock();
 			rsp = smack_ipv6host_label(sip);
+			rcu_read_unlock();
+		}
 		if (rsp != NULL) {
 			struct socket_smack *ssp = smack_sock(sock->sk);
 
@@ -4078,7 +4083,9 @@ static int smack_socket_sendmsg(struct socket *sock, struct msghdr *msg,
 		    sap->sin6_family != AF_INET6)
 			return -EINVAL;
 #ifdef SMACK_IPV6_SECMARK_LABELING
+		rcu_read_lock();
 		rsp = smack_ipv6host_label(sap);
+		rcu_read_unlock();
 		if (rsp != NULL)
 			rc = smk_ipv6_check(ssp->smk_out, rsp, sap,
 						SMK_CONNECTING);
-- 
2.25.1

