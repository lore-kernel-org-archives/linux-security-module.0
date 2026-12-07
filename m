Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663950;
	b=16xI6Ze4DhNybzU1H+Mez+A7TOcnjECWEcuATkn0zUQkr5z9dZ8fUtL/r7Vp6KpafArI
	 8ZGMyBH/+9F7+Lh16PK6bbMQ5H8/1v1vJr0OJv0B3SdRPefwH7ENe6sWA0T9sN5mrhVEe
	 +mKbpxbHOuSPzGYiyrZhDI9QmgXY7dFiXaeF4DEZWF/NOY+zyngLpi7T/cpdoJd3XBGRt
	 jSdxwxsE50Ra1m3EumGtOsal/epvbboEwKqgOWKKP8ypsxgGpHJtcx6dj2A41bIARhulE
	 bYPqCcGe81UXdnKieokRWsoYS0RLwkEzQnCFeKC1d6WCtKMPf8NhRw/9D3uQ/siESTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=aFYiuzYMJC9RgakhT7i5KLRwTzVUTK7gomZrzAD6Y2g=;
	b=5q5yod28xQUVEBye4NCda9H7sOkAr8EW14ns7cfcXScYNGNC2E6ExmK/YSB1F7vUOAwx
	 RdD1cFtTE8XagR3GXwMFYLwHdPMSkbhu/lM/SMghu2/lkUzf2ppL3pt76L5mqxZ3UEO0s
	 wGjI9AAS+XBlojAJsNdUvgL+5g86KoVzWvuDNHJ7XgfNfR4Oycaq2EqOFUbuo3v5dpGRF
	 MQPcEQl5R1p4xVmBtstFlyS7Y7fSofUVIGNErECBCavoIMrj6pzs/pfMtyktGhvS6aWVO
	 abNbWzQ/LF1dESa04DwT7m2uPLotb/I7aDdP3bOHzspMruOjZ85DG6eH5jxK5jV7pjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b="kB/wa5et";
	arc=none smtp.remote-ip=45.157.188.15
Received: from smtp-bc0f.mail.infomaniak.ch (smtp-bc0f.mail.infomaniak.ch [45.157.188.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7394B606A335
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 17:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7394B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=kB/wa5et
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjpjc74KFz2f7p;
	Mon,  7 Dec 2026 18:19:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796663940;
	bh=aFYiuzYMJC9RgakhT7i5KLRwTzVUTK7gomZrzAD6Y2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kB/wa5etJicKcZBhUcPYYLF7eoAexgg4iHnctKeifT37hVWYOQx5m7t9xLItGys1o
	 QJdDrPizEyQIEvJ3QLcJQ7nEPS36qRsppxNL97vbTL9/t9wk51lzb8dvG5kCIFHYtm
	 mpX4jwkgtEk1Ao4ndgioNU9RDiOE43K7ayxenD9w=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjpjb2vXKzx3D;
	Mon,  7 Dec 2026 18:18:59 +0100 (CET)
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
Subject: [PATCH v2 2/2] landlock: Document the access-control threat model
Date: Mon,  7 Dec 2026 18:18:48 +0100
Message-ID: <20261207171850.2666336-3-mic@digikod.net>
In-Reply-To: <20261207171850.2666336-1-mic@digikod.net>
References: <20261207171850.2666336-1-mic@digikod.net>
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

Landlock restricts a task's ambient rights, as described in the original
submission [1].  An enforcement report needs to distinguish a missing
check from use of authority already granted or an operation that the
policy never restricted.  The general kernel threat model does not
describe that boundary for a Landlock domain.

TCP and MPTCP illustrate why this distinction matters.  The TCP rights
apply to TCP sockets, not MPTCP sockets, even when an MPTCP socket
communicates with a plain TCP peer.  Extending the TCP rights to MPTCP
could turn operations allowed under existing policies into denials.
Separate rights let Landlock extend coverage incrementally without
changing what those policies restrict.

Document how to identify the applicable restriction and subject.  A
missing check on one operation differs in impact from losing an
inherited domain, and other mechanisms may still deny the operation.
Link to the userspace guide for file descriptor rights and credential
selection.  Retitle the document to reflect its focus on Landlock's
security design.

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Günther Noack <gnoack@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Willy Tarreau <w@1wt.eu>
Link: https://lore.kernel.org/r/20210422154123.13086-1-mic@digikod.net [1]
Closes: https://github.com/landlock-lsm/linux/issues/64
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---

Changes since v1:
https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
- Classify the documented operation rather than its effect alone, and
  cover loss of restrictions without an explicit domain transition
  (pointed out by Noack).  Distinguish intentional TSYNC policy
  replacement from such loss.
- Classify a missed check as under-enforcement even if another mechanism
  denies the operation.
- Describe per-category permissions alongside access rights and scopes.
- Make the TCP example hinge on the socket protocol, and explain why
  separate MPTCP rights would preserve existing TCP policies.
- Distinguish an open file from a new open relative to a directory FD
  (suggested by Noack).  Refer to the userspace guide for file
  descriptor rights and io_uring delegation.
- Clarify that userspace chooses best-effort fallback; the kernel
  rejects unknown handled rights.
- Keep impact brief and drop the sandbox-construction guidance and
  duplicated limitations and logging details.
---
 Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst |  4 +
 2 files changed, 94 insertions(+), 4 deletions(-)

diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
index 98c2e7139e8d..934bff3a6c21 100644
--- a/Documentation/security/landlock.rst
+++ b/Documentation/security/landlock.rst
@@ -3,12 +3,12 @@
 .. Copyright © 2019-2020 ANSSI
 .. Copyright © 2026 Cloudflare, Inc.
 
-==================================
-Landlock LSM: kernel documentation
-==================================
+=========================
+Landlock: Security design
+=========================
 
 :Author: Mickaël Salaün
-:Date: November 2026
+:Date: December 2026
 
 Landlock's goal is to create scoped access-control (i.e. sandboxing).  To
 harden a whole system, this feature should be available to any process,
@@ -29,6 +29,92 @@ constraints can be added.
 User space documentation can be found here:
 Documentation/userspace-api/landlock.rst.
 
+Threat model
+============
+
+This section concerns policy enforcement.  Vulnerabilities in Landlock's
+implementation, like those in other kernel code, are also subject to
+Documentation/process/threat-model.rst.
+
+What Landlock protects
+----------------------
+
+A Landlock domain is the policy enforced on a thread.  It is attached to the
+thread's credentials, inherited by its children and preserved across
+:manpage:`execve(2)`.  Its restrictions come from the rulesets enforced in
+successive layers:
+
+* A layer declares the access rights or permissions it handles.  Its matching
+  rules grant exceptions to the restrictions, for example to open files beneath
+  a directory or to exercise a particular Linux capability.  For a given
+  access, the grants from matching rules in one layer form a union.
+* A layer can scope an outgoing interaction.  For example, it can restrict
+  signals sent to other processes to recipients in the domain it creates or in
+  descendant domains.
+* Some restrictions are implicit.  For example, a sandboxed tracer thread can
+  only establish a tracing relationship with a target thread in the same or
+  a descendant domain, regardless of the rights its rulesets handle.
+
+The domain allows the intersection of the accesses allowed by its layers.  A
+thread cannot regain access by enforcing another ruleset on itself.  Threads of
+one process share an address space and are not security boundaries.  A
+successful sys_landlock_restrict_self() call with
+``LANDLOCK_RESTRICT_SELF_TSYNC`` replaces the sibling threads' policies with
+the caller's resulting Landlock policy rather than adding a layer to theirs.
+
+Authority already held
+----------------------
+
+Adding a layer does not revoke rights already attached to an open file.
+Those rights stay with the open file when its descriptor is inherited or
+passed to another process, even one in a less restricted domain (see
+:ref:`landlock-fd-rights`).  In contrast, opening another file relative to a
+directory descriptor is a new access: the descriptor identifies where to
+start lookup, not which files the task may open.
+
+Landlock can restrict a caller's access to a service's socket, but work
+performed under the service's own credentials is subject to the service's
+policy, not the caller's.
+
+For asynchronous work, the submitting thread and the credentials that govern
+the request can differ.  For example, an io_uring file open can use a
+registered personality's saved credentials (see
+:ref:`landlock-io-uring-credentials`).
+
+Classifying a report
+--------------------
+
+Identify the documented operation and the Landlock restrictions that should
+have applied to it, including which credentials should have governed it.
+Consult :ref:`userspace-api/landlock:Kernel interface` for the scope of each
+control.  A Landlock restriction applies to the operation it covers regardless
+of which system call performs it.  For example, the TCP connect right covers
+connecting a TCP socket, even implicitly.  It does not cover connecting an
+MPTCP socket.
+
+* **Under-enforcement:** Landlock fails to enforce an applicable restriction,
+  even if another mechanism ultimately denies the operation.  Unexpected loss
+  of an inherited restriction is also a security bug, even without an explicit
+  domain transition.  The sibling synchronization described above is
+  intentional.  Holding a capability does not exempt a task from an applicable
+  Landlock restriction.
+* **Over-enforcement:** Landlock denies more than its contract requires.  This
+  is a compatibility bug, not a bypass.  An intentional implicit denial is
+  not over-enforcement.
+* **Not restricted:** A policy can leave a covered operation unrestricted if
+  no explicit or implicit restriction applies.  An operation outside
+  Landlock's documented coverage for the running ABI and kernel configuration
+  is a coverage limitation.  Best-effort sandboxing is a userspace choice:
+  the kernel rejects unknown handled rights (see
+  :ref:`userspace-api/landlock:Compatibility`).
+
+For an enforcement bug, distinguish a missed check for one right from loss of
+an entire domain; other access controls, including DAC and other LSMs, still
+apply.  Follow Documentation/process/security-bugs.rst for security reports
+and Documentation/admin-guide/reporting-issues.rst for ordinary bugs.  For
+coverage requests, see :ref:`userspace-api/landlock:Current limitations` and
+the `Landlock issue tracker <https://github.com/landlock-lsm/linux/issues>`_.
+
 Guiding principles for safe access controls
 ===========================================
 
diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 5a1b99e89e31..906b35201a84 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -669,6 +669,8 @@ for writing, sidestepping the ``LANDLOCK_ACCESS_FS_TRUNCATE`` right.
 
 The truncate right is associated with the opened file (see below).
 
+.. _landlock-fd-rights:
+
 Rights associated with file descriptors
 ---------------------------------------
 
@@ -688,6 +690,8 @@ both before and after the enforcement.  It is also possible to pass such file
 descriptors between processes, keeping their Landlock properties, even when some
 of the involved processes do not have an enforced Landlock ruleset.
 
+.. _landlock-io-uring-credentials:
+
 Delegating io_uring requests
 ----------------------------
 
-- 
2.56.1

