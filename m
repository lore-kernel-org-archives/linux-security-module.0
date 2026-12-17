Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497839;
	b=PPQclDQblHBI9j8nVue2FdMD52F+rJqCS0VaFdN1DeeBEM9pjCTQZ9HF5SVTDHsQwDCs
	 cReNSWj/9DPN2MX9KZsv28Yp/iOLq96mO+4j2iY8HafQu44UBjxut6JSSXGA4Kj0I7k0a
	 kLgoypOMm5+1nRVJnebUYsV1hdHobbpRld87T9LF1ttGDCZj1BYQh5KXJJLtVLOeAdAAx
	 NVTIvUlP3ZK6T68NrgeEloZRIZDLvoPebtUEq3xYEeaNFIR6ZW67WrhYOaXDbahmheZbL
	 nJrVq/mRFls6y1XDr8BtkP+UcEPdb1erQajCCqMIqkfasUshFtIMTjgbrNlZ40/gQpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497839;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=ijSsCyPslQ/cK0ahTOEmlwEgYyYY2LWpL0jYi5RMCDU=;
	b=i68W4Q7IjVvHr7bpYkWqbMjSijObVCgDl66pcGZ7R2zV6/3FVtVvy9CnaYt30RJX/+8v
	 OztH9s77tode/SO7dc/494rjPblmOBQt8x+YYrcXl7enc44SSzYIZS+x2kusMU0c3/Qd8
	 b/oTobEk5nsaqj+/oypyf7rWocoQtYEUCmSHiPX8MQP8UQhKP2C+jcHWnORIWYhf2iPYm
	 zIKcWhVvEwIkD7yPJjqkZCMl7B5KBZtBYH8d93kXs4FktMfw9LeU5AZYQ5a9uXK4qGte7
	 LiBDqSaZBTni3YuKfulMLu4B1CBCUyf5v04iEd5zOy4TqJNEjM+qcahBqAJIv6laDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvGnXQvM;
	arc=none smtp.remote-ip=95.215.58.158
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45E6606A681
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 08:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45E6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvGnXQvM
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hwzAILLGPTuZAPrFZRu3yrD9nI9dkrbgBGO18qJd+js=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797497835; v=1; x=1798102635;
 b=LvGnXQvMm7DnP8rnA58Y1H/0pCQMDzQtN2bJoeuHiRr6aXrg0iLYojIXUJEw7JyrgYVUczDV
 WWoJVTXNSuTneXzpoDqchmuWe2zITeBmWwbX80ftzfhMGcWO1i82xgHAFosTxQ1i5knqngmuHKb
 RcSYwxNLz+7GatJPsoXfexVE=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e78a68d6332c051;
	Thu, 17 Dec 2026 08:57:15 +0000
X-Mizu-Trace-ID: 0e78a68d6332c051
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Thu, 17 Dec 2026 03:57:10 -0500
Subject: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
X-B4-Tracking: v=1; b=H4sIAOWjI2sC/x3MywqDMBBG4VeRWTvgBDHSVyldePmNAyYpiUqL+
 O4NXX6Lcy7KSIpMj+qihFOzxlAgdUXTOgQH1rmYTGM6MWJ5wbDzlj2fnhHi4Vb28DF9eWxkRD8
 bK11LpX8nLPr5v5+v+/4B1Um+AGsAAAA=
To: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 linux-security-module@vger.kernel.org, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

security_vm_enough_memory_mm() runs the vm_enough_memory hook of every
LSM, which commoncap, SELinux and Landlock use to check CAP_SYS_ADMIN,
and passes the result to __vm_enough_memory().  The result only decides
whether the caller may use the admin reserve, which only
vm.overcommit_memory=2 (OVERCOMMIT_NEVER) keeps.

The default heuristic mode and OVERCOMMIT_ALWAYS still run the
capability checks, and shmem charges NORESERVE files such as memfds one
page at a time, so allocating 4 GiB of a memfd runs them a million
times.  This takes about a tenth of a memfd fallocate().

Run the hooks only with OVERCOMMIT_NEVER.  For the other modes, withhold
the reserve in case the mode changes to OVERCOMMIT_NEVER meanwhile.  BPF
LSM programs cannot attach to this hook and the checks are not audited,
so the cap_capable tracepoint no longer firing for them is the only
visible change.

Allocating 4 GiB of a memfd with fallocate(), or with
MADV_POPULATE_WRITE on a mapping of it followed by process exit, on a
32 vCPU VM with the capability and SELinux LSMs and
vm.overcommit_memory=0, median of the per-boot medians of 10 runs over
3 boots of each kernel, range of the per-boot medians in parentheses:

  step                before (ms)             after (ms)             change
  fallocate()          895.1 (885.5-900.0)     798.4 (786.6-814.0)   -10.8%
  populate and exit   2881.8 (2853.6-2973.6)  2687.2 (2660.5-2743.4)  -6.8%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 security/security.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/security/security.c b/security/security.c
index c50f833d55a6a..20d83458a6619 100644
--- a/security/security.c
+++ b/security/security.c
@@ -30,6 +30,7 @@
 #include <linux/overflow.h>
 #include <linux/perf_event.h>
 #include <linux/fs.h>
+#include <linux/mman.h>
 #include <net/flow.h>
 #include <net/sock.h>
 
@@ -741,7 +742,8 @@ int security_settime64(const struct timespec64 *ts, const struct timezone *tz)
  * Check permissions for allocating a new virtual mapping.  If all LSMs return
  * a positive value, __vm_enough_memory() will be called with cap_sys_admin
  * set. If at least one LSM returns 0 or negative, __vm_enough_memory() will be
- * called with cap_sys_admin cleared.
+ * called with cap_sys_admin cleared.  The LSMs are only consulted with
+ * OVERCOMMIT_NEVER, the only mode that uses cap_sys_admin.
  *
  * Return: Returns 0 if permission is granted by the LSM infrastructure to the
  *         caller.
@@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *mm, long pages)
 	int cap_sys_admin = 1;
 	int rc;
 
+	/*
+	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
+	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
+	 * meanwhile.
+	 */
+	if (READ_ONCE(sysctl_overcommit_memory) != OVERCOMMIT_NEVER)
+		return __vm_enough_memory(mm, pages, 0);
+
 	/*
 	 * The module will respond with 0 if it thinks the __vm_enough_memory()
 	 * call should be made with the cap_sys_admin set. If all of the modules

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-feat-lsm-vm-enough-memory-b01be8d27164

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

