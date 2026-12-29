Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562015;
	b=EiHSZe7vtnKkVWDdErR1mNPZgNnwsfAIU2VvbCzRGAoCScAOP8QD8e+jeFeyr22Jbr58
	 /3SDIysdEE0bGTEZt85hTR2NrUZYYPc397+OcTIjZoMWupTTgLPjLYg43BZ6rl6dyGWeI
	 kVpaQ5LKOJBT3/RAfajUnqZl9hvDyfTKbSVyyBmCuyEW/li2fWD22Vir1GYRpYjlUCthA
	 Dkjk2W9h0Eg8Mrlc1wp4JAxAG6fa4M+Oiv7Z+kFFrxuBspNZrr7lx6kPmYDMMGXqjvkdM
	 up8tDKUGimuC2uWpKYAepN/zpR8OhPoxBKJHxwK8cSr2ic85Li8hG2GZiNKKfkdrBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLPAcX2iTJi+fkNd5ysY0b5ou3bA1SvsFX0lLUrY5zU=;
	b=ebm3aVgzgzEqfKNT3Lu1+W0RtioZNKKQFdUO7ah73eBUNeqCRuzlcAm9un3HF3UOJmZY
	 AcVDCe3NrtxfrPhmRaRv9GrJt+ZjmCfW+wSpmN7MaND5TJcO4spQtQPfQ+FnzZ1614+MG
	 I9vVz81by0ojxGE55eFjcGGQUScIYHLB62SYVGCZiR+fwX2Qny0VeDzdF+WO/wegI43sX
	 Y48e9hvqWmY1vUsG9GPoFPmAp5j9Fr2Xr1qOOILWukQkMR3cyKJ8FVJ5dlh91sFivNaQe
	 obRrRob/K79gJuOFEgN0C65syC9cK9RTP6paucj/4UKVhEdWKlPvGWCkFQdor00hvqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAC4Ik0h;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF01A606A682
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF01A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAC4Ik0h
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4256485a91.3
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562014; x=1799166814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLPAcX2iTJi+fkNd5ysY0b5ou3bA1SvsFX0lLUrY5zU=;
        b=mAC4Ik0h6YFgnhcFfODe1w0vgfGoFPcBfNCUmQEE+BIwrtj++OxWrIyq5WPhyYMzbh
         hKUmk9eKzyCjekNhXmYbcMTMWHmCX7hqe9I2yI6KuEGx2dDW/lfOjE2Z2rJuoBEOvd8b
         RuP1cgfq6+4JNEkyaU46c8BGTHmDNfCymI502vzQbBlQqx8VyrkQUlgBaB7GEYq7hZLs
         iDKVq1B7giNVqsb4oDlNzBvhBNYdTWXm6rJZXYe4o9bEIb4/9WVRIc3gSU93YcdNy7No
         fjtVO3xxK1dlSMKv6m228cjaFZhDeQ+Guz4lXp79RLlE0s9q8bQuhY/1lIVbdbFIs1Bu
         v9UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562014; x=1799166814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLPAcX2iTJi+fkNd5ysY0b5ou3bA1SvsFX0lLUrY5zU=;
        b=lcaKgsozYnxa0eZqG7QRpWA4IgBMkNV/xaDauluNszDZeKn3ICn/dDSGw1izO9IKt7
         9CBicy4mZ3Gjnh6nAYIanKz6h6mK16KTok4wTYbeH1bxFx0eVBYFJ58a4WttAinkKXD3
         tFhkqF1fRQiLzNwQabSLaluTJwfZKByyf0Zogq3cvq8aA2k7fW3O9pOAaY92ND+RnLne
         S7r/02X4ONE2zzGppys6hkniXhGXT5G6ecgT9v3HmVG7APmzxx2m1tO9ST1CygmbGZez
         QE/xXBxr4Yt+fjUMl8+TzO7Nx2R26Vmp3hnI3s4qJb4n8cWJmEN502N4lxYxwQmzeLT3
         4kJw==
X-Forwarded-Encrypted: i=1; AL+hErEJ1O6kAtlD9WPJRnoDRRCCyskA1yefi9M+JEtKI9AF+O3DUAH+Bv18rMCQriVNEY9l3SAJxscb8cmbQ/VPpbcEDX31bQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNlU2ecOMnta9BWcfupEDo/4zts7T6ilC3MCMuiXp+KvwXMpU2
	k9IF0zLbz5y8+mMlUEiaZxPQwpsuG825vY158X3icGaK6ZStTQLdXdbP
X-Gm-Gg: AZFdTZfwgEiJ/Wp2WueOIZJ/3+ag2V6lfImzZXJpBa0FNkl3uR4ofYNhSZ1jxwlyEUt
	Rvo46//UPmAIX2IOq7uIt8ectRVBn0YSVcbgXNsXCg/j13M5bG65pBt28UDZd3rRsGnxjT/ccHd
	mctV2wSyIP2ozcrahSmkGt0zT4rYoqkPpHxoaiKKNgRD50Dx7CIdTLC5IzfU52s7HKsVfnA7oj3
	/SE2nFBmIfygagGyrjpsDbvht3pWSfGPaxlUmZtjUjdCWL7m28rNZ7FfP360W241rEgIb4La1Ir
	5FAAJ1Q0q4DYZSI/wxI3UVBGHUyONBIyD6HQg+62CzkoyZ+RrAzh2cZnUiQQcGoy+HI1PjF1MEa
	0eJC1vuvdSQOiEPP9ZZVKY7noKEIpaytNJB7Dt0huDojgb8TKiJkHv0prqhiL25SalDyksh7V7L
	GOWvDkaFO3TFWYWcXkkrC9N/UTwbENDRwSCDubxjKFMyBeHf5id413DJJNQtnxZidsBdcTAZnGq
	4yhYljlMy+1pkyfO3hollXtRPY3HGRx0NYsj4upVemhEhYKAEePwOiTnmWa6Hc1+hpWReeBrLao
	jWL6XoiRkIqJf8KJugXeTV3wQR7mmIkUQczqtklYweekUelWZfWKCL9wIHIC2gKQW+H1DUOA3CI
	VPrppBvoIDfBREevEqtcHEmg7CdZkj12sYve6bRuUYuVqETylfPIiA76DCWS76QSHr0ns+zEycX
	UvMITSbnsoJigGgknT/Tza
X-Received: by 2002:a17:90b:2b50:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3bbbb6b58e0mr21073727a91.29.1798562013933;
        Tue, 29 Dec 2026 08:33:33 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:33 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 13/14] Documentation: Describe Full Mode Labeled NFS on the client
Date: Wed, 30 Dec 2026 02:32:21 +1000
Message-ID: <20261229163222.2650404-14-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

Describe the gss3label mount option, what it needs from rpc.gssd, how the
client's and the server's policies interact, and its limitations.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 Documentation/admin-guide/nfs/index.rst       |   1 +
 .../admin-guide/nfs/nfs-labeled-nfs.rst       | 243 ++++++++++++++++++
 2 files changed, 244 insertions(+)
 create mode 100644 Documentation/admin-guide/nfs/nfs-labeled-nfs.rst

diff --git a/Documentation/admin-guide/nfs/index.rst b/Documentation/admin-guide/nfs/index.rst
index 3601a708f333..66b93ccb6676 100644
--- a/Documentation/admin-guide/nfs/index.rst
+++ b/Documentation/admin-guide/nfs/index.rst
@@ -9,6 +9,7 @@ NFS
     nfsroot
     nfs-rdma
     nfsd-admin-interfaces
+    nfs-labeled-nfs
     nfs-idmapper
     pnfs-block-server
     pnfs-scsi-server
diff --git a/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
new file mode 100644
index 000000000000..72029ff1d300
--- /dev/null
+++ b/Documentation/admin-guide/nfs/nfs-labeled-nfs.rst
@@ -0,0 +1,243 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================================
+Full Mode Labeled NFS on the client
+====================================
+
+In Full Mode Labeled NFS (RFC 7204) the NFS server enforces mandatory
+access control (MAC) on each request with its own LSM policy, applied
+to the LSM subject label of the client process the request is made for.
+The client tells the server that label with an RPCSEC_GSSv3 (RFC 7861)
+label assertion.
+
+
+Mount option
+============
+
+``gss3label=none|user|host``
+	With ``user`` or ``host``, every request asserts the label of the
+	process it is made for. With ``user`` the label is asserted with
+	the user's own Kerberos context; with ``host`` the client host's
+	machine credential vouches for it (multi-principal
+	authentication), which servers that only believe labels from
+	trusted hosts require. ``user`` needs ``sec=krb5i`` or
+	``sec=krb5p``, and ``host`` needs ``sec=krb5p``. The default is
+	``none``: no label is asserted. The option cannot be changed by a
+	remount. Mounts of one export with different ``gss3label``
+	options do not share a superblock, and so no caches.
+
+For example::
+
+	mount -t nfs -o vers=4.2,sec=krb5p,gss3label=host server:/export /mnt
+
+The option needs an rpc.gssd that sets up RPCSEC_GSS version 3 contexts
+when the kernel asks for them (``rpcsec_gss_version=3`` in the upcall),
+built with a libtirpc that has ``rpc_gss_seccreate_version()``. With an
+older rpc.gssd every labelled request fails with ``EACCES``.
+
+If the server does not accept a label, the requests made for that
+process fail with ``EACCES``: a refused label is never replaced by no
+label, since the server would then judge the request as another
+subject. If the server refuses the label of the process doing the
+mount, the mount fails with "access denied by server".
+
+
+Which label is asserted
+=======================
+
+The label belongs to the credential a request is made with, which is
+not always the task that sends it:
+
+- Requests a process makes directly (lookups, OPEN, GETATTR, ACCESS,
+  SETATTR, ...) carry that process's label.
+
+- Writeback and other requests made for an open file carry the label of
+  the process that opened the file, at the time it opened it.
+
+- Requests made while mounting carry the label of the process that
+  calls mount(2), normally ``mount.nfs``.
+
+- Requests made with the client's machine credential carry no label:
+  setting up the client ID and session, lease renewal, and, when the
+  server grants ``SP4_MACH_CRED`` state protection, the cleanup
+  operations CLOSE, OPEN_DOWNGRADE, LOCKU, DELEGRETURN, TEST_STATEID and
+  FREE_STATEID, with any GETATTR in the same compound. The server treats
+  these as unlabelled requests (its ``default_label``, if it has one).
+  Opens and locks reclaimed after a server reboot carry the label of the
+  process that opened the file.
+
+- NFSv3 mounts and locks (the MOUNT and NLM protocols) are separate
+  services, whose requests carry no label.
+
+Open files, NFSv4 state owners and the access cache are kept per label
+as well as per user on such mounts, so two processes of one user with
+different labels do not share them.
+
+
+Labels must exist in the server's policy
+========================================
+
+A label is sent as the client's context string (label format specifier
+0) and the server interprets it with its own policy. The client's
+policy plays no part in what the label means on the server. RFC 7204
+assumes the client and the server share one MAC policy; nothing in the
+protocol checks that they do.
+
+A label the server's policy does not define is refused
+------------------------------------------------------
+
+For SELinux, the whole context must be valid in the server's policy:
+the type must exist, the role must be allowed the type, the user the
+role, and the MLS/MCS range must be valid. If it is not, the server
+answers RPCSEC_GSS_LABEL_PROBLEM and that process gets ``EACCES`` for
+every request on the mount. This happens whether the server is
+enforcing or permissive, since it cannot act as a subject it cannot
+represent.
+
+Different policies define different types. Debian's reference policy,
+for instance, runs mount(8) started from an unconfined shell as
+``unconfined_mount_t``, which Fedora's policy does not have. A Debian
+client mounting from such a shell is refused by a Fedora server
+however the server trusts the client, while the same client's
+``unconfined_t`` and ``httpd_t`` processes, whose types both policies
+define, work.
+
+What the process sees
+---------------------
+
+- Every operation fails with ``EACCES`` (``Permission denied``),
+  including path lookups and ``stat()`` of files whose attributes the
+  client has cached: walking the path needs an ACCESS decision for the
+  process's own label, which the server never gives.
+
+- The client logs (rate limited)::
+
+	RPC: RPCSEC_GSSv3 label <label> for uid <uid> not asserted: -13
+
+  and the ``sunrpc:rpc__gss3_refused`` tracepoint reports
+  ``auth_stat=LABEL_PROBLEM``.
+
+- Refusals are not cached: each new attempt asks rpc.gssd for contexts
+  and makes an RPCSEC_GSS_CREATE call again. A process that keeps
+  retrying costs a round trip per attempt.
+
+Same name, other meaning
+------------------------
+
+A type both policies define is accepted, and the server then applies
+its own rules for that type, which may not be the rules the client's
+administrator had in mind: ``httpd_t`` in one distribution's policy is
+not the same set of permissions as ``httpd_t`` in another's. The
+server's rules are what count for every request that reaches it.
+
+Policy changes on either side
+-----------------------------
+
+Renaming or removing a type in the server's policy makes every client
+process running in that type fail on the mount at once. A policy update
+on the client that runs a program in a new domain does the same until
+the server's policy defines it.
+
+File labels go the other way
+----------------------------
+
+With the ``security_label`` export option, file labels come from the
+server's policy and the client interprets them with its own. A type the
+client's policy does not define shows as ``unlabeled_t`` on the client,
+which the client's policy then enforces for local access, and the
+client logs::
+
+	nfs_setsecurity() <label> <len> security_inode_notifysecctx() -22
+	SELinux:  Context <label> is not valid (left unmapped).
+
+Trust
+-----
+
+A host the server trusts to assert any label can assert any context the
+server's policy defines, including unconfined ones. List the labels
+each host may assert in the server's ``gss3_trusted_hosts``.
+
+What to do
+----------
+
+- Run the same policy on the clients and the server (same distribution
+  and policy version), or one written for both.
+
+- Check that a context is valid on the server before relying on it::
+
+	printf %s 'system_u:system_r:httpd_t:s0' > /sys/fs/selinux/context
+
+  fails with ``Invalid argument`` if the server's policy does not
+  define it. ``seinfo -t <type>`` lists a type, when setools is
+  installed.
+
+- Mount from a domain the server's policy defines. Mounts made by
+  systemd from fstab usually run as ``system_u:system_r:mount_t:s0``;
+  a mount unit can choose its context with ``SELinuxContext=``
+  (systemd.exec(5)), and an interactive mount with ``runcon``::
+
+	runcon system_u:system_r:mount_t:s0 mount -t nfs -o sec=krb5p,gss3label=host server:/export /mnt
+
+- Restrict which labels each client host may assert on the server.
+
+
+Caching
+=======
+
+The server checks each request that reaches it, but the client answers
+many accesses from its caches without asking the server:
+
+- File data in the page cache, including mmap()ed pages, is read
+  without a READ. Buffered writes go to the page cache and reach the
+  server later, as writeback made with the opener's label.
+
+- Attributes and directory entries are served from the attribute and
+  lookup caches while they are valid.
+
+- With a delegation the client handles opens itself, without an OPEN.
+  With a directory delegation the server tells the client about new
+  entries, with their attributes, and the client answers ``stat()``
+  from them.
+
+What keeps a process from data cached for another is that it has to
+open the file first, and the open asks the server: an OPEN made with
+the process's label or, when the client holds a delegation, an ACCESS
+check made with its label (the access cache is kept per label), which
+checks reading and writing but not SELinux's separate ``open``
+permission. Path lookups likewise need an ACCESS decision for the
+process's label on each directory. The server's policy therefore
+decides who may open a file, and every read and write that reaches the
+server is checked again, but the server does not see the reads and
+writes the client serves from its caches. In particular:
+
+- A process that receives an open file descriptor, by inheritance or
+  over a socket, uses it without the server knowing its label. Requests
+  made through it carry the opener's label. The client's own policy
+  checks the use of the descriptor (``fd use``) and access to the file
+  with the file's label.
+
+- After the server's policy changes or a file is relabelled on the
+  server, files already open keep working from the client's caches
+  until the data is read from the server again. Relabelling a file
+  recalls its delegations, and the Linux server recalls all delegations
+  when its policy changes, so that new opens ask it again.
+
+The client host is trusted to enforce its own processes' labels for
+what it caches, as it is trusted to label them truthfully in the first
+place. To have more accesses reach the server, mount with ``noac`` and
+``lookupcache=none``, disable delegations on the server (``sysctl
+fs.leases-enable=0``), or use ``O_DIRECT``.
+
+
+Limitations
+===========
+
+- A version 1 and a version 3 downcall for the same user can cross on
+  a pipe rpc.gssd shares between them, which costs a retry.
+
+- pNFS and LOCALIO are not used on a mount that asserts labels, since
+  I/O that bypasses the NFS server would not carry them.
+
+- If the server asks for a security flavor that cannot assert labels
+  (SECINFO), such as ``sec=sys`` on an export below the mount, the
+  client does not use that flavor, and access there fails.
-- 
2.56.0

