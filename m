Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417919;
	b=S4v04xF5PGpQqaNJwxKEtY0MhhGSed/KntB7ud+QenBH445UNUMuwRZFGaPc0dO5LjFo
	 +MmRJQ5TV9CaT6FcingmEVOa71rp4iMxOtKugKKZ7za+eykXslbcIMThGsE7mgv/ZxWJs
	 yqkuqGnWU61DpcL4YKsSmroaj1cDq2GSmuRKY4s8gx3r29nV1oz/X6eQhlQ3h3yoGQWHq
	 e8ZAo9tzde2q8ONAwECxWAGfnNaOvtmAGGi6drnsvVbLvn+Av82JH7uLVNgO1TNYB2iPY
	 IMQyjAUzBk8K1W0m7b1PcGoOYJQpAgAtC2NiDjXZY3H0Wfmw4kQmprh+oVFGXxxr6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=vx6CZ93h4Y2zZCwzyI2J49101yXPmna4sGEAFivLGvw=;
	b=Mi9cxnU9i/9mA7ymoQeK+Eeqq/2dHQJYZ6a+Y99xMxq4oWRdjH253A5vDMCOSyrUQhmN
	 xiv8QJT7QaEq2GFXlWdtUoAzEV5t/PDnmYQ40JVl65qYpBvcRceOi3tzCtcnFN+VYEGZq
	 TJpv6u6Vg1biWVPjmSGMJu+QHqcpTDqKh39X043cJXMP7hs3GA/ymsu2xgYV7P0ZKGIDz
	 bXIrxo/4Frcq4OgJCcAmmkPo1lmkcYgPgnSlNvABddnrzX5Znqy8DDBwOdtwbfSApWe91
	 /n1uF6p7tkZMZfk3GtBjYE/naucM2gj/AI7QAOA7TB7Zc6ZZkxuKo2ogWbhYGPeF/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=YPSGbwr8;
	arc=none smtp.remote-ip=45.157.188.11
Received: from smtp-bc0b.mail.infomaniak.ch (smtp-bc0b.mail.infomaniak.ch [45.157.188.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F4E606A32C
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 10:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F4E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=YPSGbwr8
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jq9Y30gXkz19vm;
	Wed, 16 Dec 2026 11:45:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797417910;
	bh=vx6CZ93h4Y2zZCwzyI2J49101yXPmna4sGEAFivLGvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YPSGbwr82l/qlQVGs11EN0+PkIzDJmpjbCuncTymlNRkvym3b7vfX+7wFU/toam6q
	 LltktKJzpOpj4so1TUrdjbEQMD04L+b9AGnR6Vpjv/SXjOtDfhBh+9xg9m/F0Rlj1V
	 tD2pNYUF+WHyn0s11l+YctSQY8n9E/jDrQGqK0K4=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jq9Y12rGWzxHv;
	Wed, 16 Dec 2026 11:45:09 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH v4 1/2] landlock: Document the risks of sharing io_uring rings
Date: Wed, 16 Dec 2026 11:44:54 +0100
Message-ID: <20261216104457.377718-2-mic@digikod.net>
In-Reply-To: <20261216104457.377718-1-mic@digikod.net>
References: <20261216104457.377718-1-mic@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Sharing an io_uring can expose saved credentials to other submitters
without changing their Landlock domains.  Warn sandbox authors about
sharing submission access and explain when to enforce policy so it is
reflected in credentials saved by personality registration or SQPOLL
setup.

Document the warning next to file descriptor rights to distinguish
sharing submission access from passing an already-open file.  Use a
file-open example to show how a selected personality can deliberately
delegate authority under its saved Landlock domain.  Warn about
thread-only enforcement at the setup example, since that concern is not
specific to io_uring.

This follows up on Günther's standalone documentation patch [1] and the
discussion of delegation [2].

Cc: Günther Noack <gnoack@google.com>
Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---

Changes since v3:
https://patch.msgid.link/20261207202349.2805999-2-mic@digikod.net
- Clarify that the sharing warning concerns who can submit to the ring,
  and describe personalities and SQPOLL setup credentials separately.
- Warn about leaving sibling threads outside the policy in the ruleset
  enforcement example, not in the io_uring subsection.

Changes since v2:
https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
- Warn that sharing submission access can delegate authority through
  registered personalities or SQPOLL setup credentials.
- Explain when to enforce the policy for both credential sources.

Changes since the standalone io_uring patch:
- Narrow the credential discussion to explicit personality selection for
  a delegated file open and explain why registration order matters.
- Place the subsection after "Rights associated with file descriptors"
  rather than under "Current limitations".
---
 Documentation/userspace-api/landlock.rst | 43 +++++++++++++++++++++---
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 7cc5fde48262..9afac00fdabe 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -8,7 +8,7 @@ Landlock: unprivileged access control
 =====================================
 
 :Author: Mickaël Salaün
-:Date: November 2026
+:Date: December 2026
 
 The goal of Landlock is to enable restriction of ambient rights (e.g. global
 filesystem or network access) for a set of processes.  Because Landlock
@@ -388,10 +388,18 @@ The current thread is now ready to sandbox itself with the ruleset.
 
 If the ``landlock_restrict_self`` system call succeeds, the current thread is
 now restricted and this policy will be enforced on all its subsequently created
-children as well.  Once a thread is landlocked, there is no way to remove its
-security policy; only adding more restrictions is allowed.  These threads are
-now in a new Landlock domain, which is a merger of their parent one (if any)
-with the new ruleset.
+children as well.  Enforcing another ruleset can only add restrictions to the
+calling thread's own policy.  These threads are now in a new Landlock domain,
+which is a merger of their parent one (if any) with the new ruleset.
+
+.. warning::
+
+   Without ``LANDLOCK_RESTRICT_SELF_TSYNC``, enforcing a ruleset leaves
+   existing sibling threads' Landlock policies unchanged.  To sandbox the
+   whole process, use thread synchronization when available (see
+   sys_landlock_restrict_self()), or enforce the ruleset before creating other
+   threads.  Successful thread synchronization replaces sibling policies with
+   the caller's resulting policy rather than adding a layer to theirs.
 
 Full working code can be found in `samples/landlock/sandboxer.c`_.
 
@@ -688,6 +696,31 @@ both before and after the enforcement.  It is also possible to pass such file
 descriptors between processes, keeping their Landlock properties, even when some
 of the involved processes do not have an enforced Landlock ruleset.
 
+Sharing io_uring rings
+----------------------
+
+A thread that can submit work to an :manpage:`io_uring(7)` ring may be able to
+use credentials already saved on that ring.  This can let it perform new
+operations that its own Landlock domain would deny, without changing that
+domain.  Do not share a ring with threads (or processes) that should not be
+able to use those credentials.
+
+``IORING_REGISTER_PERSONALITY`` saves the registering thread's
+credentials as a personality on the ring.  Threads submitting to the
+ring can select a registered personality in the submission queue entry.
+
+With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
+saved at ring creation when submitting requests, even if no personality
+is selected.
+
+Enforce the intended policy before creating an SQPOLL ring or registering a
+personality, so it applies to the thread whose credentials are saved.  Later
+restrictions do not update the saved credentials.
+
+For deliberate delegation, a sandboxed thread can let another thread open a
+file on its behalf using a registered personality.  Applicable Landlock
+checks on that open use the domain saved at registration.
+
 Compatibility
 =============
 
-- 
2.56.1

