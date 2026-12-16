Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450299;
	b=RD8v0dB8/k8dYZDhyRCNbeI8Kg24IeMKvQgAbPCiLbIaz+HbuNMjZNyWVyszdpDuQ+ta
	 P4i19BzuhNgdMT+2l8wNnkPWfTSHr9FchUc3SBnR9tNPTVYOaq3970+akDABaZ6bLDOnz
	 8YUbi0Dzl3kANpDhYQK34HIIgKOvcaseW3kWE8JzLb1RpztWyYEMDWCOkfmeYHMBPBmPK
	 v2P9oP7w870/swBkmisIGtI0SJg7S8t13aOFReWVNIK6bkKZjm/+jje7rrgVXpdLyV0FQ
	 Q3nK4yywR7qdelLz8V8bjel3hVr3gqCJiTylU6+baJZvraYTjkrx4S5/0GRogiWP1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=Wnb233YlmVQHIFuhAv266VNLVi8xvO/4BhLrfvMQqaA=;
	b=m/3GIelT4t2CX7lsoEzM19emIMKazmd4bUNmOwSGx7kUI3F9Sp8twu6aGmKxtAPcfu8B
	 gMvbKKfKIHRU8hGu0/s2nJveAgiIaBa5irxhIvd5GykBSRf6CchBct6xdV0YTYFHg+hNY
	 rD+FAwzn+aBc+XWOWZrabzcduKIIy0M8PQMPxfecytmG+o1YJB58+1gLWE0CiD3XToxLG
	 VEEbc8kxQ6btXI/ijqJKLVzsfk+4Lq89RMJxJOJ2yryVUNfRCqTzhFSKMN2hXGimm/LpT
	 cQGOfHPQVdFAmHekWi6qp2TOvdS22th3k3zzXBSvl8pHa+sdOUnvD4xfwUVSMw1Va2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=Uy+Tv+7a;
	arc=none smtp.remote-ip=45.157.188.15
Received: from smtp-bc0f.mail.infomaniak.ch (smtp-bc0f.mail.infomaniak.ch [45.157.188.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D87606A31D
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 19:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=Uy+Tv+7a
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch [10.7.10.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqPWl0zxZzy2f;
	Wed, 16 Dec 2026 20:44:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797450290;
	bh=Wnb233YlmVQHIFuhAv266VNLVi8xvO/4BhLrfvMQqaA=;
	h=From:To:Cc:Subject:Date:From;
	b=Uy+Tv+7aOqnra+rbM75A0FKn37tXnjPWL3p8GnlZd2nS01hacKI1MxU77so71ZMHm
	 bA1i3dF4D4FK0JBomCz3okpm4HD4mMix4lEsy8pM5KG5V5xVwF/1CAZu2EI7wkC2Ve
	 4FOsBFhQ0kaK69HD09rhhKZ1HQwwk8z9xjVJ8p+M=
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqPWj5VfVztMX;
	Wed, 16 Dec 2026 20:44:49 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH] landlock: Recommend the Rust and Go userspace libraries
Date: Wed, 16 Dec 2026 20:44:36 +0100
Message-ID: <20261216194442.413875-1-mic@digikod.net>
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

A survey of open-source Go projects using Landlock found increasing use
of direct system calls [1]. Recommend the maintained Rust and Go
libraries up front so readers can reuse tested ABI compatibility
handling rather than implement it themselves.

Move the best-effort rationale to the compatibility section so it
applies equally to readers using a library or the system calls. Explain
when to use strict enforcement without changing the C example.

Title the page "Sandboxing guide" to distinguish it from the security
design page, and retain the old anchor for existing links.

Link: https://blog.gnoack.org/post/go-landlock-stats-2026 [1]
Cc: Günther Noack <gnoack@google.com>
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---
 Documentation/userspace-api/landlock.rst | 39 ++++++++++++++++--------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 6931bb64c43c..6fd474575da2 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -3,9 +3,11 @@
 .. Copyright © 2019-2020 ANSSI
 .. Copyright © 2021-2022 Microsoft Corporation
 
-=====================================
-Landlock: unprivileged access control
-=====================================
+.. _landlock-unprivileged-access-control:
+
+==========================
+Landlock: Sandboxing guide
+==========================
 
 :Author: Mickaël Salaün
 :Date: December 2026
@@ -26,6 +28,19 @@ Developers can also easily check for Landlock support with a
 If Landlock is not currently supported, we need to
 :ref:`configure the kernel appropriately <kernel_support>`.
 
+Landlock libraries
+==================
+
+When using Landlock from Rust or Go, we strongly recommend the `Landlock
+crate <https://crates.io/crates/landlock>`_ or the `Go Landlock package
+<https://pkg.go.dev/github.com/landlock-lsm/go-landlock/landlock>`_ rather
+than calling the system calls directly.  The Landlock team maintains these
+libraries and tests them across kernel versions.  They simplify sandbox setup
+and help it work across kernels that support different Landlock features.
+
+See the library documentation for examples.  For guidance on handling
+differences between kernel versions, see `Backward and forward compatibility`_.
+
 Landlock rules
 ==============
 
@@ -101,13 +116,8 @@ to be explicit about the denied-by-default access rights.
             LANDLOCK_PERMISSION_CAPABILITY_USE,
     };
 
-Because we may not know which kernel version an application will be executed
-on, it is safer to follow a best-effort security approach.  Indeed, we
-should try to protect users as much as possible whatever the kernel they are
-using.
-
 To be compatible with older Linux versions, we detect the available Landlock ABI
-version, and only use the available subset of access rights:
+version and filter out unsupported ruleset features:
 
 .. code-block:: c
 
@@ -738,12 +748,15 @@ handled access rights explicit enables the kernel and user space to have a clear
 contract with each other.  This is required to make sure sandboxing will not
 get stricter with a system update, which could break applications.
 
+Because we may not know which kernel version an application will be executed
+on, it is safer to follow a best-effort security approach.  Indeed, we
+should try to protect users as much as possible whatever the kernel they are
+using.  Use strict enforcement only when specific restrictions must be in place
+before proceeding.
+
 Developers can subscribe to the `Landlock mailing list
 <https://subspace.kernel.org/lists.linux.dev.html>`_ to knowingly update and
-test their applications with the latest available features.  In the interest of
-users, and because they may use different kernel versions, it is strongly
-encouraged to follow a best-effort security approach by checking the Landlock
-ABI version at runtime and only enforcing the supported features.
+test their applications with the latest available features.
 
 .. _landlock_abi_versions:
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: d2d03f753f07b39bd6004c072bb7d4c0a1b3df66
prerequisite-patch-id: e42e8100c4c24e7bef66829d060a9fe06692fa08
-- 
2.56.1

