Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417920;
	b=jgyMeOSeUFgFuxM1t2KcOCO1rQXf/23eN8Vecj/82QLPsxufGL5DaDMwcxBRLFSKgEKl
	 XTjNRRvauqrlBX6Pdmk4eWgX1QgG4E5yzG9NyzuSQUDz/pqe7GXJvRMSMHe56z6Qj0O7x
	 orGrGTkcCSV/W5EJUjC45IGX1lqfmq9XumuuYxU4+Rq1c5X2Vs4OTnS5JDezui5BJ6HLI
	 xPjxJB2bGsS99gjClidOQtjfO0cPysE0AYH2eTd4v3uL1hEuuY+9pI/g3rBZfwbc0PFnK
	 SbNKMnhyDLf2EgtlUKiOGKlgLGNMwmzZWV066cojmA+RhDd6N2BCOPW7aX5Bm3QpUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=FHggFF3gC06tR9M/Fg3rle/U7Emf7i6fitZoJb9ukBM=;
	b=ZpWshdJpbCgb5GodoPx8xmu8vkU0vhIoDf+zKAHuH3icmde5x3Xl43pLMmy4lMb5eM5M
	 OJeK0zT4gvbTdx1ri+hFDTzUFj+543cixkitGCYHs5EJXjigKfawps2o8nHw4Y3gF/upY
	 Qbiuvka/dj97Y1s87xatCDC2MxLH+nvqOFsSfW1SquKqWRK8rVtgt+jwFtcPX9YkSSeKd
	 HqZICwl1ndpGXNfH6zoQh+xJQeoPXdIDVnC8N0Bsm5AaTtGCX1aQpHQHVIzhnXIo9TDp+
	 2NLr4Q39rTK3Czy5Nx1MQHBXoVdVtQCGNibL4XR/os8MIv8ugoc3RCZN37G26dMq8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=myfy+dH0;
	arc=none smtp.remote-ip=185.125.25.9
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch [185.125.25.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E316606A331
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 10:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E316606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=myfy+dH0
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jq9Y46fT9z184p;
	Wed, 16 Dec 2026 11:45:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797417912;
	bh=FHggFF3gC06tR9M/Fg3rle/U7Emf7i6fitZoJb9ukBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=myfy+dH0aew0gTJHLt0rmKbqscLZHL2VspRz/NVvYAPWWuRzgpV1ygKprPE+RZEiF
	 fpOkVxsPnFDn1Cmr5KvfNxpngl30Lg2ZOQ11ILY3d7Wazg6BD0WfZBv6gtgNXCHZL2
	 rlnTqMtWvG0smfYqxKh9O3f4LjPreq16m8h5rY7o=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jq9Y30lqKzxFP;
	Wed, 16 Dec 2026 11:45:11 +0100 (CET)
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
Subject: [PATCH v4 2/2] landlock: Document the access-control threat model
Date: Wed, 16 Dec 2026 11:44:55 +0100
Message-ID: <20261216104457.377718-3-mic@digikod.net>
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

Changes since v3:
https://patch.msgid.link/20261207202349.2805999-3-mic@digikod.net
- Explain the layer checks in terms of an attempted operation, and
  distinguish rights on an open file from credentials for a new open.
- Name TCP Fast Open, clarify the report categories, and point feature
  requesters to the mailing-list archive as well as the issue tracker.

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
 Documentation/security/landlock.rst      | 104 ++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst |   4 +
 2 files changed, 104 insertions(+), 4 deletions(-)

diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
index 98c2e7139e8d..8226bd0e77b6 100644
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
@@ -29,6 +29,102 @@ constraints can be added.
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
+:manpage:`execve(2)`.  Each enforced ruleset adds a layer.  A Landlock domain
+allows an operation only if every layer allows it.  A thread cannot regain
+access by enforcing another ruleset on itself.
+
+* A layer declares which access rights and permissions it handles.  Rules
+  grant exceptions to these restrictions, for example to open files beneath a
+  directory or to exercise a particular Linux capability.  Where a rule grant
+  is required, at least one applicable rule in the layer must grant each
+  handled right or permission the operation needs.  Some controls also allow
+  access without a rule, for example through a domain-scope exception.
+* A layer can scope an outgoing interaction.  For example, it can restrict
+  signals sent to other processes to recipients in the domain it creates or in
+  descendant domains.
+* Some restrictions are implicit.  For example, a sandboxed tracer thread can
+  only establish a tracing relationship with a target thread in the same or
+  a descendant domain, regardless of the rights its rulesets handle.
+
+Threads of one process share an address space and are not security boundaries.
+A successful sys_landlock_restrict_self() call with
+``LANDLOCK_RESTRICT_SELF_TSYNC`` replaces the sibling threads' policies with
+the caller's resulting Landlock policy rather than adding a layer to theirs.
+
+Authority already held
+----------------------
+
+Adding a layer does not revoke rights already attached to an open file.
+Those rights stay with the open file when its descriptor is inherited or
+passed to another process, even one in a less restricted domain (see
+:ref:`landlock-fd-rights`).
+
+Opening another file relative to a directory descriptor is a new access.
+The descriptor identifies where to start lookup, not which files the task may
+open.
+
+Landlock can restrict a caller's connections to a service's socket, but work
+performed under the service's own credentials is subject to the service's
+policy, not the caller's.
+
+Asynchronous work can use credentials, including a Landlock domain, different
+from those of the submitting thread.  For example, an io_uring file open can
+use a registered personality's saved credentials (see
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
+connecting a TCP socket through :manpage:`connect(2)` or as part of TCP Fast
+Open.  It does not cover connecting an MPTCP socket.
+
+Classify the report by what Landlock was expected to enforce:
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
+* **No Landlock enforcement bug:** The active policy may permit the operation
+  or leave it unrestricted.  An operation outside Landlock's documented
+  coverage for the running ABI and kernel configuration is a coverage
+  limitation.  Best-effort sandboxing is a userspace choice: the kernel
+  rejects unknown handled rights (see
+  :ref:`userspace-api/landlock:Compatibility`).
+
+For an enforcement bug, distinguish a missed check for one right from loss of
+an entire domain; other access controls, including DAC and other LSMs, still
+apply.  Follow Documentation/process/security-bugs.rst for security reports
+and Documentation/admin-guide/reporting-issues.rst for ordinary bugs.
+
+Before filing a feature request for an operation Landlock cannot currently
+restrict, check :ref:`userspace-api/landlock:Current limitations` and look for
+duplicates in the
+`Landlock issue tracker <https://github.com/landlock-lsm/linux/issues>`_ and
+the `Linux Security Module mailing-list archive
+<https://lore.kernel.org/linux-security-module/>`_.
+
 Guiding principles for safe access controls
 ===========================================
 
diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 9afac00fdabe..6931bb64c43c 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -677,6 +677,8 @@ for writing, sidestepping the ``LANDLOCK_ACCESS_FS_TRUNCATE`` right.
 
 The truncate right is associated with the opened file (see below).
 
+.. _landlock-fd-rights:
+
 Rights associated with file descriptors
 ---------------------------------------
 
@@ -696,6 +698,8 @@ both before and after the enforcement.  It is also possible to pass such file
 descriptors between processes, keeping their Landlock properties, even when some
 of the involved processes do not have an enforced Landlock ruleset.
 
+.. _landlock-io-uring-credentials:
+
 Sharing io_uring rings
 ----------------------
 
-- 
2.56.1

