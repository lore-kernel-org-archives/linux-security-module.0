Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563017;
	b=BMB8sb3Jaq6onT+COFkIiksZrki+TmcoCi6hSbxDVbWnV32cu1LwlkeIb9Xdxw24Akkc
	 1B7J8X5UuYHo7BkoHVQKd7tCoakyJTvt1mp1Pq1afinQyJq/emCJ1OJw0GL/IxHfE3jUQ
	 lEklJgoFDhA7u7QOtwxcLZtR57+aOSUI1JVkpd/bDTXkMnX3zNu5Kx9kyP0D0M4fqlEJF
	 qRCgg6W6JLuuaVTA50yQ/p9RdroaetfTEONQIzYVZ5kb3srCE9mpT8LveqK5qJgN495C7
	 +rskDAtw3er/CxDO32XCOKSfxQXKOpV7kni8VVz5NRQkVoAL7lRPN4L4dXIZgbgOfPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
	b=ZXUU2GgT+TzxNU6RLTTqSHQcraIPD1uPVt1kGsQJ5NDSGg727Yd2TBeUE/7T2h/UeTJV
	 sXp7RG4ouWP6UQbZYue3mvDw2mCBGl5QqM4SFp8e5JbSb1Mpg4VtDzmrmy4Bx2Z4c9xhs
	 OEV3A/sPmnXlKHh/Z+22Rn0UvY0kgeNCNXgs3z8BfxhUA6rSxaU9zz5AOGs0RZWDpwIc6
	 mx2i5eTtPzRf1jI7Cg7zkCn/z90fmH2HrMjE97BRVkGStFOoI82tHMQfph+xPJTXH6can
	 jAdVOosXN0RPD0yWYJncdy+ZMuF4TdOtv42xqHv+ePssymTOocMbUXc2/TNU0iwIHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD7C606A31F
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso12636661c88.0
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563016; x=1799167816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=dFLMh1Vl9BUcyoEk/1oxIZuvhkIk4+eumD/zwbnCQfgHm6VirVzcidIvGrhVSli3O9
         L2WyTwxlVgxYkgAZTpVSEgfzxGKjwqUgxfUye+JEajgHbiA0Shns492W1cIh+DrMBOLA
         B4Lug/+nXNS7cIgjogvD2XZ6fUDODhoGsdWT3JpZyHOn20dHT1Y3f7qMjxBTFJeAFAqX
         hoM+757OmbBaHnhtuiz8ntgKMBAleE9yzNcwm3l18Fdougw3LsKSsrAWR590j1RCXD0w
         LHGSu0zS0Vk5TqE8bty4LICvEAFa5FBeKXlbIEXiuB85i/Yc7bxb5Z28IcLlol/PkcNP
         ztyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563016; x=1799167816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=qTGDMbJRjGLu7w19R/gGAS5/K4SXXrGP7FuwcAVRWnWNtEUvVDGok+aXUiOSKT/fMl
         nWD/H34YBil88DxUAcSnOxjAWcwno2ISD33O/NgZ5moF2Tif5JIVq9J9YxAV1tj00NNd
         ObqYEJPhpr0JJxEgELUEuXDZHrhVwMBPkTMQn7tcMc4AvKnlyjudQGpDk8Q8ke/75xrL
         C1ZmJ4gCZIqtb2C/U8RVv75wEBL9lHLQUkvg0FN1qUUr2UNTreRBLktxTZjaHwcb/CTd
         Fq176B95IWOG6+MDX9MwIZyA1PfURHrW8Lgk+UYCCfuxQ1yx9LSGwJr9/tIE6e5AkgHn
         ZNeA==
X-Forwarded-Encrypted: i=1; AL+hErFYgkHGtJZQ7e+rxfoGwsSo6vN8SkdI3hF4CY9S96UkV9poncCYA9YFHE2OYFwLJHXK22rpoibv5m7TWIH+RM2yiqB6wHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwVN6IFCajRD/aVQbDfyfpOgFx5O2IpgrhZ1augwYP/gGd3Kps
	p3i9RpLv6oIAclPqubrzm0eFSexSDOkegO33lWLwtybHXzWXRxTgMxE/
X-Gm-Gg: AZFdTZdQoZYAJCg+7zxZdqHh47bbzri13m+p43hxU888byVHzvBhrR4csi1A+F60QMd
	NYs9KZ0aYo5taRgGv/QGO4ULUKVaq+vJ8bBAMC/jR3UFyPL3xB2XGWPzeDEi+YGS599FOq2a2rm
	t9f0dxp0qmxq7t2mQ+4rJwClQKZ7TgLLPm4V6PEQ3YG5XNHYahnviqx5H2rh+GSJ2jK+ApPsxuW
	99XQWrZC3780OdKFHrAfPpovyav470QsMbU+Y8I+XI9+7tIBgy5ePMQZ+BmLHt1cN3kgD+82VAl
	mzDRJ2ax5DwO6bao0tGiyDOwi5l2XGNv4iKVb2igSDh+qaElxdXHsJdwQXAJqxvZ5fevN5uCRYk
	26/Moj7o3ftS/wwEUIyqBCMh1Ozcc9CICW/ovLi+M/WTvcq0mC5A3mBnc4lE9jD/eyaqgn8qpHQ
	b+bGAgYXHFOwRIERIx/GJPYH7iJyk9FnddxPEyLGR4na8kKFSIkKQ73tnX20eiEFe8C2LCTVOgD
	Xh7Ph9/jZvD5MQawnX8CQdJ4NH8TFCzcOvHmY/ypCt1v5VqCfx8YIz4KtrcEbW9DtjueiWfcjnc
	mXKz9xIf7E7knHJ+7MDxb18I6gKIKxXtBMmoPCT4TAP/oGY6FyataY0rqeesnwc1TDsh2JAGFM8
	5AD3C6E3WHiof7lEQ6bxBO1kXJX68UjmE/DwwgOoem5LYu8FyHwpOgm7/IzG/3FJrb6zJ3q8qP6
	CJNHt6
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr22972052c88.28.1798563016320;
        Tue, 29 Dec 2026 08:50:16 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm92518313c88.1.2026.12.29.08.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:50:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: bound the number of keyrings visited by a nested search
Date: Tue, 29 Dec 2026 23:49:16 +0700
Message-ID: <20261229164916.46379-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

search_keyring_tree() limits the depth of a nested search, but not the
number of keyrings it visits. A keyring that is linked from several parents
is searched again through each path, so the amount of work can grow
exponentially with the depth. The whole search runs under rcu_read_lock()
and does not check for signals.

An unprivileged user can stay within the default key quota and still make a
single system call search for tens of seconds. In a VM with 2 vCPUs this
took about 25 s and triggered an RCU stall on 7.4.0+ (ec4bfec84). On
6.12.123 it took about 73 s and also triggered a soft lockup. The task did
not react to SIGKILL and another task bound to the same CPU did not run
until the search ended.

Count the visited keyrings and fail the search with -ELOOP after 2^18. A
search that reaches every keyring through one path only needs that many
distinct keyrings to hit the limit, which is far above the default quota
for non-root users.

With the limit the same call returns -ELOOP in less than 10 ms. Finding a
key in deeply nested and in 150 sibling keyrings, searching for a missing
key and refusing a cycle give the same results as before.

The problem was found with the help of Claude (claude-opus-5-6), an AI
assistant, which also wrote the fix, the tests and this description. A
reproducer is available to the maintainers on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..6009eb9df 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,7 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..092280854 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of keyrings visited as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
 			      (1 << KEY_FLAG_REVOKED)))
 		return 0;
 
+	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
+		ctx->result = ERR_PTR(-ELOOP);
+		return -ELOOP;
+	}
+
 	if (search_keyring(keyring, ctx))
 		goto found;
 
@@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyring,
 	}
 
 	ctx->skipped_ret = 0;
+	ctx->nr_visited = 0;
 
 	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
 		kleave(" = false");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

