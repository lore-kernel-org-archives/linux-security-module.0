Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594404;
	b=Td6pi/m55uQPWNs1fmG0a+OPqceh2Bog9c/tUXDRz0BMRSaLfgHZzqnw4V0YbEAIi4Yx
	 3drgopQmb+D9CngOmxbq4R4eBiY44GLDcfHqB3k60k0wH2cZJGXYUyImEdcdKfdhu/bQW
	 dSNqlUXYDrFVU0zQVtCLF+lmPUzibmTgGZ/2S9QNM5Lw6sjvg9NBDWhnRCJyYxQ7snZQt
	 I9MjtJQgOVEO8cblN4L2nD+Kt5lPANLJ+MMMyJlngGjDnZHr7UBE1XRfqV3eLNTMsv1sM
	 h0xHreULB1ziTuwrnKXMfFKzQsGXI1ecMdc9ol09cfzqpEIJ65oCIHne9cAa1HrIc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594404;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=uL0xc5q3tH6pnExI8FiI+lFNvJ7PIoxIZHpThz5M5ns=;
	b=atsrA/ZEIizuSMvf0KeJATl/hjO3F3iccnBkABDijIMtpCrwaJUVCefYvts27w0geWXv
	 B0iwHWyZIZ3SWPaCBhl+THaOAjex8xhIo0YX9IgZb3L5UPDM/jQUReQ6kU1OjourfRTz8
	 xBfS3yBnJSsmVFfSrEjRBx+wsvHVXJ8c2CiBRgLuRT7A5QmziupcInOk7UixXHnkLxUn7
	 nzpibpYf73SPZhqJ69usdzYGfE/sXObw70DLTZFfguhuK16kVDDy5TadTUH/dG7MTUxLz
	 JIYf9uhMuEpk69QdLTZhUF5k8fAWUTMMm5SCpOisO0ijVjYu5V4pChhgVdRZd5WUrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035C4606A335;
	Wed, 30 Dec 2026 01:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035C4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: f5168edc03f011f29a56ed5b684f684d-20261230
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_LANG
	HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN
	HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:39331759-13f3-4039-bfe3-24b9c5edecb5,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:39331759-13f3-4039-bfe3-24b9c5edecb5,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:d641bc263b3f85cb75f0bca17602ebb3,BulkI
	D:261230093308KO98763L,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f5168edc03f011f29a56ed5b684f684d-20261230
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 853983463; Wed, 30 Dec 2026 09:33:04 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Heath Luke Sims <sims39@hotmail.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	=?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
	=?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	landlock@lists.linux.dev
Subject: Re: [PATCH] selftests/landlock: Avoid overmounting /tmp in cap_test
Date: Tue, 29 Dec 2026 20:33:01 -0500
Message-ID: <20261230013301.497894-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <SY7P300MB019826E4796393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
References: <SY7P300MB019826E4796393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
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

On Tue, Dec 29, 2026 at 16:06:43 +1100, Heath Luke Sims wrote:
> Replace the /tmp overmounts in both cap_audit.noaudit_probe_not_logged
> and exercise_cap_trace_denial() with a shared
> create_tmpfs_trusted_xattr_file() helper backed by memfd_create()
> (MFD_CLOEXEC).  memfd_create() allocates a tmpfs/shmem inode (enabled
> via CONFIG_TMPFS -> select MEMFD_CREATE and already used unconditionally
> in fs_test.c), preserving the exact shmem_listxattr() ->
> simple_xattr_list() -> ns_capable_noaudit(CAP_SYS_ADMIN) test path
> without modifying the mount namespace or adding headers.  If fsetxattr()
> fails, the helper logs the error and closes the memfd before asserting.

Looks good to me.  Both call sites hold CAP_SYS_ADMIN, and the memfd
still reaches ns_capable_noaudit(CAP_SYS_ADMIN) via shmem_listxattr() ->
simple_xattr_list().  Avoiding the /tmp overmount lets audit_cleanup()
delete the exe filter rule again.

One nit: checkpatch.pl --strict warns about a From:/Signed-off-by: name
mismatch ("Heath Luke Sims" vs "Heath Sims").

Tested on arm64 KVM (2 vCPU, KASAN, PROVE_LOCKING, UBSAN), base
19ccdec18fd3, with cap_test run from /tmp/ll/cap_test and the audit
state read back over NETLINK_AUDIT:
- before: cap_audit.noaudit_probe_not_logged passes (1/1) but leaves
  audit_rules=1 behind; a second run (cap_audit.denied) fails with
  -EEXIST
- after: both pass, the full cap_test suite passes 37/37, and the
  audit state is audit_enabled=0 with audit_rules=0 after each run
- with vm.memfd_noexec=2: cap_audit.noaudit_probe_not_logged and
  cap_trace.noaudit_probe_not_traced pass 1/1 each, and a full cap_test
  run passes 37/37, all with audit_rules=0
- no KASAN/UBSAN/lockdep warnings

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
