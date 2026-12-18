Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595265;
	b=nOTAm6OjLmqQWintJyKG+zW+WSJ5BxyLVgBXeiFvFrkIypVLAB563xej+CNaj0EsqJEH
	 drVbXQ11/Z0dE97U7+MGm7Ae9lzhKFZVSHwfxlrGukr2OcZUyqP3rOGPPgnDQsyQH1bJW
	 08QMgo8UilHMaeeN4t631FKMzGG1zqrbDUfRizAjiEAD4GktEyczcZ1s1TbrBcfVFF4dI
	 vUIYLyqS6YdrrG/gVgYIU22Xz7xZDJaEipjPl7ebtFJPebm+TrIUhPCOUT97fCMgbCxSa
	 FU6Vc2VIaQ/t02/nzJTOU3Nsx4QlAwH4oxddzkLrGndH6I6JEJb7nTzCcA64kuulfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
	b=Dj+4bY9z/S8S/LeaH0TW43hlDjQ3atr167n/h+5JcyxA83K0ii6cs+sHFg8bsB30a9aR
	 Krsf5DRKkJucHWohF+L3LFVRb/p3av3xdQQmqoB+ZWEAI6D62RP858hSvKCk9lCEtvtk7
	 46f4UAvNhSeQC3N/gzUs00asojORy5Fw6Xb7D5dJYmoAakV4m+vcfYekR8LFMibmueaJi
	 UaoWe3GfunAwx4Ogw09Mr4cLLN2izUCUp43gsCMwVNDBncCh49eHmqi7Fo5sYwT8rRKNo
	 /z/fkjZ+xV8FESMDWMtHYwYchvkUSCL5Aitnb/T0P4HsByJ4Da/GPfohEjFCEpDf69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="e4qxDVP/";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C04606A32D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 12:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4qxDVP/
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2460363c88.0
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 04:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595265; x=1798200065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=e4qxDVP/9Aoebma8qEqC2KYLjLIdtIqWDhz8ewrEDAm62BpFuhaMzsv2d/MDTCvsFO
         y8DEMceLi1AauEIbBlwabw+5i/ncCefzq053qw/XNivNpjmwMsWovE4VlP087aPucpxL
         Y3DJbER3w06GaEFFr2usBfeYJ6oMFClZua6EYr/Ca3zEVIb9osreqMqfmf6lFvSzyRB9
         BgrLBouiT+ObBqMGuKqFUFTKZhTwzeAB9kiCvgT0nAbN/+tfgsjOedtEjZI5V6X5uGTM
         Zn5KZxodHgeEIu2AhJKGOEAirsEM+97XyaCSceHsSZFgIz3EB47ZmzMO07c5vNXqnETU
         1NKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595265; x=1798200065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=zfRb5uXA1K4F67EW2x9/+1MRdn5VTZ6lOj8R7EgIUoH9kePCvHUi14HIgbW2XoDLBR
         Lm1bgliRTP0Ad8IM+upHQF+d6062ka01kc8VUbKU33njFHWflhKIv23Zu4K9ir2/JTIL
         Xqnpl1jejOeTVDzE44LnUfgOp5CcMIgdV1lNakp7ytZDgIU64SWElrNiABYzD5E3kf9C
         uK5o84bHzSJCWNYMbFUJ1NMxjqdXdY/NkNAUWsNdliyIClr9vAAxGMPCuJuhcZabbbsv
         BdBR9UjylM1HmPq1k9y0JXFYw1goklhuYkkk3ETwP+TV49DayC8eKa0zXPDFGKnomEWI
         tFMA==
X-Forwarded-Encrypted: i=1; AL+hErFlWudlfkwVbdQ6yBulF2jfXbhT8/diHkoifKiNrsGzLxKSbFjWVFgDt6PkNvJBtRdCQwL0yrum4PBIm0AuRu18N8tR5Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHswC5254MoKrvbC7Xr3iPxGNaSBMq/hGxD4mJFTpEtAbi9S3f9
	HAeESNDcEqb9PuOVxTxl8B/64xmI1EEjJtfQxVjD1LAMNDlaAH6jhLwBgFnUOsfqhB7a
X-Gm-Gg: AZFdTZdlSMjy5zBH/d8De03rtTPMiW9CApcLIwWNPTo5FrNGSxEh4k7fAc6z7pSIrJc
	njb09/B23xu2qDkMxWfGVSmYqRBmTqMQ4A0grSuadjM+P3rGxuZHZoaK2+Flhx9ykgJSmOGgzZL
	d2zNhu1dIjf1gDbJjVmS+4XK6UWxr8s/ridF6HD/EG0RhLl/Qj75rXLzukfkAaD05arB0/ElrPw
	QMnHaZY1bj++/OLsxMSeG16F08yIkoU6Lcs8EK6PzH12NK+Vn+0EdxUS4gqlxP6rouqflK21iQ+
	4DVxvq5P9fFFXB/GCiV2WxpmXaZxcMovmt1+cPmtDhTeyWb0k87D1pgVAof0SVg4fXQHCOIB2hd
	acSgjtAQ9wVYe4EoCcwtx5mbswD2BauhcfqF6Dcb9CtXBetkHY4yvFQ0Xq4YfqcPt0bPuusGHb3
	rbz4ZcZMq+AQYvjo8uGKMWDzvCpzu/4tV/QeYPsucQRbZED60TqRNfNzZfKjqqv737+QFMRFKOf
	7UQUWMqMjjKk3DyxDCGS1EvGyi0k3cQPX+v25qlBjLOlLuqx1SLaOzT+415pGpVRKvnUOg9BPGS
	Lo/IAJ+GbT3RfuW+Q7xc0pAYX/pOxpCVqn4hv65GT/ySIUe3dS7Ul2gwGYJwgvj3giubW39ymNz
	Ilr180PWxLkiT0XSfcborgy9EZPMBpV4h9dFJzygfY+ObfL82X1OLhfNLHa3Tt/9dvOX0/V6zrw
	Ei0iLFw1jgU6x0paZq2lpls8mTXrdL7DKKVRQRDCKzk+d49Xbway1qrhhI
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr6787353eec.27.1797595264358;
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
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
Subject: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Date: Fri, 18 Dec 2026 17:29:46 +0530
Message-ID: <20261218115947.11385-6-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Check unshare and setns against the bound task's authority. Neither
has an LSM hook, so they call KAP directly. Every namespace type is
checked, and setns checks the type of the namespace it is given.

Unbound tasks are not checked.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 kernel/fork.c    | 4 ++++
 kernel/nsproxy.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index eb198c8df..4216a2de3 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -52,6 +52,7 @@
 #include <linux/cpu.h>
 #include <linux/cgroup.h>
 #include <linux/security.h>
+#include <linux/kap.h>
 #include <linux/hugetlb.h>
 #include <linux/seccomp.h>
 #include <linux/swap.h>
@@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
 			 current->fs != current->real_fs);
 
 	err = check_unshare_flags(unshare_flags);
+	if (err)
+		goto bad_unshare_out;
+	err = kap_check_namespace_flags(unshare_flags, "unshare");
 	if (err)
 		goto bad_unshare_out;
 	/*
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3fb1595a4..d41d7f5e9 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -25,6 +25,7 @@
 #include <linux/proc_ns.h>
 #include <linux/file.h>
 #include <linux/syscalls.h>
+#include <linux/kap.h>
 #include <linux/cgroup.h>
 #include <linux/perf_event.h>
 #include <linux/nstree.h>
@@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	if (err)
 		goto out;
 
+	err = kap_check_namespace_flags(flags, "setns");
+	if (err)
+		goto out;
+
 	err = prepare_nsset(flags, &nsset);
 	if (err)
 		goto out;
-- 
2.43.0

