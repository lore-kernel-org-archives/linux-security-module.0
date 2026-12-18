Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595206;
	b=n+EMo801FKVuZ09uNIEHf6GcUC9YlEVVc9c2dKjagRe3yvP7ZukyE3jhgrDtVH/sEX7b
	 GPgvedF6wh9nBIWsQCD2o3e0n0yHuGxQIbW81cr6LdUkXVRmIvLafBVJHix0yoQZrwLRd
	 KCnlVo1dgYBWqtFnB+9ahHLLYZil2ruv8/iRGqhrnYe9emLnigMk2x5swiTmFnnO6IQBE
	 IaWIwA4nKIPIfBwSbsVCRDZzBxk1OjEZNke3zZvGlIruG2x3DA4bH2KFSQ9/qu8SUfcui
	 1UBmeLbnxqcbz3C7KvM0oHCH03HUjqSpSYysE92+N7PHO/ImlolgH6QtUOZ4orqPm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
	b=n/JDfVOTlbpFpNXFbw0C36+4IDuVrYbLMBz4oRdG0+rxX2Q7wBhDDmPeVV0vQha55qfT
	 jxMnNXphep/BItH8Jh4nsustWikG1icrbfQ6C7NojwJxSL5sdrCyjKJtlIQ48MgYt3Fr9
	 DT3+ZUvW4YEtyjry5X9GMPlk84ficJ0EDJmE4dm7i1nHWxvaXFjUQlLpC71Ei1MEqcizM
	 EsUVZyfTg2ODpS+ZtnSdX8oUXb3gIuCgJi1eMMdA+Xu0We+dGlcgYRc3QpGyjZLU0UroQ
	 om4FEI7F2emLQvSox/HFW6Z37XppehanYjR4i500PgI3Z+B3c/tVcVL32LkbqZXLlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q9PcCSDo;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E5E606A336
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E5E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q9PcCSDo
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so3398376eec.0
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595204; x=1798200004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=Q9PcCSDojfnKd8UNsZD/9VK2sksA7u/Ap8VT39BWQawaQjE/nRcSBF6USKyMaitRQc
         f9ihlUmhc+KLG5ilLxZWt4eBixwWmvfmNNFyN2COU7objhB4+s3A7fAGhThQ7/caeeIG
         jLNn70X71zfW+fzxmaRpuISHyt8aNaaLb/Fz6DhBdeoO1EsxAvwRHV8qXO8iXsrStzg4
         LpOI1jNExaS17+vZqYc1cOZ2VZF4ShzGxVdh+3mrHhdcbbTgUq+nMy86wSO81ZRj8RKl
         1+tb4p/l0diDEiJFo5Ato7PR0qmahOl0kzi+YYXIVLy4yf2nNO04mpCjc7vtYwCyz8vR
         YmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595204; x=1798200004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWX16Owr0o3D+xB2XEyyUKHxJ90332fQtzPxUSxgCKg=;
        b=kPRJgZyRdrI+vKr/yHXWg3HB8e6lPRXcg3k+cDnFI5ZuJqLMoGh/0JMqo9Otm7JRIT
         oVch6Dw3fl9hJk30arIKwKfSsbGP0Qytwt9ow8z7bz5mlHh64UxPGNyBuF4RWYtNtf8G
         KVFfG6g1O/Ymc/sbqlQsVwtqbdXx05/SJC3KYzssx22itMCedHzJBoaOf7sWzdJCDMrl
         lF/ML6BmNZYGtHNU+wi0UF/pUf9K9Vkom3RxbuYKbb2m29tu7iQCQdEs2bsVGarDhg+D
         KiStcfJHyHieepc+94rnQFHtMcYr+4jY2GMn7/SK5JCTQsebgFQ6G+9ev3NYDz6PG205
         2DLw==
X-Forwarded-Encrypted: i=1; AL+hErGdO5kfauaqsS7Z2XTGOkYuuxgpjYzA14+cWbPiFXzzDrBABfZhS9xxUiAZtOK1f3kbeaeqLb0b1xH7HeUmfS9lbGOhQRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQgjvf82Ez3Zq+3uTbU7/he+PgQcxE8+8nx2o9WQfw7jv5i6DI
	zlkqTxVH6AVYwTj1zkEwIMTd+x7hZjfLE2LdBz5VG4TNnI3eVn3yNIIPHnnMQTBkNyal
X-Gm-Gg: AZFdTZcmc2IXc7uUWuUgmzqUj/+snmJRGHIvQw/Tgyljmj31CSVfAagAD8LOn+StB4R
	Ih+2N3Ngntd+y948lyU3VkDYUJbOV+cqojr7vTExX398WBtwAcuhOVGint39U7o530L+Ozbb17S
	DQpmU4KSjFWPBfGdUSSROR0Bv7oRLFlOp5NZCSbRfTOhXPbfaQmdY9Ryey5O5iE9zTkL5AwUTjd
	EjTl26SBEkzoal7ilGxOf8by1w4ZK4VfXuVhxvgVKKz6/vZTw1kVeJkNkzrfJz5n24aoHxmeFwO
	3n3J/DNGytSc5MyzWsv39CPjRJSNxREUa+/oi/YATm/RvySt7tOsJ/WD8lg7iE4tFgE3Ob7/WhG
	KYuar866t/R/oRKBtAQqYmG/GW3+NHuVKNmMIyrcmiX+JgZBIJ8Kwqv0ba1cbjrAMCYtm66iGq9
	XhtSYak4ojbW1yHsWJOS/xpwsWnFuD3y/SFzZVisp8NInlaEpg0AC0XzCSEQPrD/sFJDcxgZ2Y4
	NsQ8Tlh/DGMUldUp7BoDTFXni2iJ01TBhEosyXhPtjCFX1JNVi56KNvq6YvLZVC0xc3Nrfbo5op
	mnSNssmVD7tPEhrfd7uYfjBw9vPF1E/9bDUoYlIP97yiuyeMok7nZRfBIp5aWURys5HkaEjT7M5
	7NbUr1yt4N5DWKNGmlw5EjVMMfJejTPgVW7noCdzJVdFN/i0hSqIII7tf/kqePIhg8qciO3O2+K
	NqK/20yLWxvRBglo6meDEfyJTdh7DLyETu0T4sg/99TdR4e2jGDGR/4yH1
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr7432405eec.10.1797595203971;
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.03.59.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:03 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 0/6] security: introduce Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:41 +0530
Message-ID: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Kernel Assurance Plane (KAP) adds an objective-scoped authority context as a
kernel object. An Intent Lineage Group (igroup) is that object: an externally
managed authority whose lifetime is tied to an objective rather than to a
process, a thread group or a sandbox, that a trusted controller can update or
revoke in place while unmodified worker tasks keep running.

v1 [1] was the design document. v2 added the implementation and moved the
control plane under securityfs. v3 [2] reworked the design document to answer
the v2 review, and v4 [3] folded in the v3 review. This version fixes what the
automated review of v4 found. The design, the model and the commit messages
are unchanged from v4, and all three fixes are in 3/6.

Changes since v4:

* Do not let an exec deny be slipped by unlinking the target first. v4
  stripped the " (deleted)" suffix that d_path adds to an unlinked file, but
  only for file predicates. Exec and execmem targets kept the suffix, so
  executing an unlinked binary through its file descriptor missed an
  exact-path deny under a broader allow. Strip the suffix for exec and
  execmem too, still matching an exact path or a trailing-star glob rather
  than a directory prefix.
* Do not let a short IPv6 connect() skip the decision. v4 required addrlen
  to cover the whole struct sockaddr_in6, but the kernel accepts the 24-byte
  RFC 2133 form, so a connect() with an addrlen of 24 to 27 reached the
  protocol without a KAP decision. Require only the bytes the target render
  reads: up to sin_addr for IPv4 and up to sin6_addr for IPv6.
* Make kap_blob_sizes static. It is only used in kap_lsm.c (W=1 warning).

Findings in the v4 review that v4 had already fixed, or that did not
reproduce, were left alone. The ones deferred are listed under known gaps.

The mm CI bot reported a build failure on v4: an implicit declaration of
swap_entry_synchronous() in mm/shmem.c, a file this series does not touch.
This version stays on Linux 7.3-rc7, where each patch builds.

The prototype runs as the guest kernel of Kata microVMs (Linux 6.18) and of
Docker Sandboxes (Linux 7.0). In a Kata guest under nested virtualization,
running the same binary unbound and then bound, enforcement adds 154 ns to a
read and 787 ns to an open, while the unhooked getpid control does not move. On
Docker Sandboxes, allow, deny and revoke were exercised on a real agent.

Known gaps, where feedback is welcome:

* Whether KAP should keep its own mediation or compose with Landlock and
  existing hooks is open and is question 1; the current series is the
  self-contained form.
* The authority wire form is a strict subset of JSON and is experimental.
* Decisions are serialized by one spinlock, and those that resolve a path
  allocate a PATH_MAX buffer before taking it. Both are prototype choices.
* igroups cannot be removed yet, and kap.procs keeps the pids written to it
  after those tasks exit. A task's binding lives in its task blob and is
  released with it.
* A thread created while its process is being bound can miss the binding.
  cgroups closes the same race with cgroup_threadgroup_rwsem; KAP does not yet.
* Control writes need CAP_SYS_ADMIN. CAP_MAC_ADMIN may be the better fit.
* unshare and setns call KAP directly because they have no LSM hook in this
  base (question 5 in the document).
* Deferred from the v4 review, each needing a design choice: memfd mappings
  are recognised by path name rather than by inode; file-backed PROT_EXEC
  mappings are checked at open but not again as execmem; ftruncate() is not
  mediated; PTRACE_TRACEME is checked against the tracee's own authority; and
  /proc/thread-self and /proc/self/task/<tid> are not normalised the way
  /proc/self is.
* There are no selftests in this series yet. Each patch was built in turn
  with KAP enabled, and the series was also built with KAP disabled, and with
  KAP enabled but networking and io_uring, or namespaces, disabled. It was
  boot tested in QEMU with lock debugging (PROVE_LOCKING and
  DEBUG_ATOMIC_SLEEP): the control plane, file, exec and IPv6 connect()
  decisions, epoch revocation of a running task and kap.default. The two new
  checks, exec of an unlinked binary through its descriptor and a 24-byte
  IPv6 connect() to a denied address, fail on v4 and pass on this version.
* The LSM ID is provisional and is for the LSM maintainers to confirm.

[1] https://lore.kernel.org/linux-security-module/20261021165748.19304-1-ketan@armoriq.io/
[2] https://lore.kernel.org/linux-security-module/20261110202246.274-1-harisudhan@armoriq.io/
[3] https://lore.kernel.org/linux-security-module/20261123114308.8103-1-harisudhan@armoriq.io/


HARIHARA SUDHAN. R (6):
  docs: security: Describe the Kernel Assurance Plane design
  security: kap: add the LSM ID and internal headers
  security: add the Kernel Assurance Plane LSM
  security: kap: add the securityfs control plane
  kernel: add KAP checks for unshare and setns
  MAINTAINERS: add an entry for the Kernel Assurance Plane

 Documentation/ABI/testing/securityfs-kap |  111 +++
 Documentation/security/index.rst         |    1 +
 Documentation/security/kap.rst           |  341 ++++++++
 MAINTAINERS                              |   10 +
 include/linux/kap.h                      |   16 +
 include/linux/lsm_count.h                |    9 +-
 include/uapi/linux/lsm.h                 |    1 +
 kernel/fork.c                            |    4 +
 kernel/nsproxy.c                         |    5 +
 security/Kconfig                         |    1 +
 security/Makefile                        |    1 +
 security/kap/Kconfig                     |   14 +
 security/kap/Makefile                    |    2 +
 security/kap/igroup.c                    | 1001 ++++++++++++++++++++++
 security/kap/kap.h                       |  160 ++++
 security/kap/kap_lsm.c                   |  908 ++++++++++++++++++++
 security/kap/kapfs.c                     |  530 ++++++++++++
 17 files changed, 3114 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/securityfs-kap
 create mode 100644 Documentation/security/kap.rst
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/Kconfig
 create mode 100644 security/kap/Makefile
 create mode 100644 security/kap/igroup.c
 create mode 100644 security/kap/kap.h
 create mode 100644 security/kap/kap_lsm.c
 create mode 100644 security/kap/kapfs.c


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.43.0

