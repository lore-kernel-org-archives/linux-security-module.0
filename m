Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037416;
	b=QHDzFcjLqSK1JREJdth9qJmPCTFFWpXf50HrXOxrQI8MIas1MQMnCsR/ve34ftsZWMNR
	 EM/cLpHCYUaWUnyOwO0vD971i/ypRh69IwqgEu5gSbEIIY9SkBGvAzbXXoYVIpT7UzI6O
	 j8q+VBn3Rmlyj6A5zSHZzSS79EPAACHARiLxCZYH9bjSpMr31gx6DxFdz86ZfB/y+IlIR
	 Y831FXhizlScMXvWe/cAyLdwoHtEHRIHlXr59LKEj/B0/awfhC9J75xQNT990pNS9HpVm
	 0nrDZHX+mlgY9DgKjlwIYbk5/CMzYUnOK5PCh6N9EaxvIfAi8IKJD1Pl9lUnCVsO/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7pLHUO/mw+4rP8wjHEyqG4NuYKdGXVTWd1Ti3LjRMd4=;
	b=Hioaio6gt0R5x6Rxkkk2o+Iin7JY23CskREjZKTuIx1k/tSbd0NAum8TaezQoqxliW1L
	 EZYLdvrjh++CGSq5HoZTSdXyti76oP7HjIe1YmNwiUxDeYMuPa3cbx48vZ3Au+4Wtd5hK
	 ZXWFEzxKUw9oHEfYeQruMTon8X8ALN1YA0/OHNyBfMIcng4ZrQHfZhbTOAxxeueQWnEMx
	 tqMh+rzjz08X5XBQVM+MAJAWfp2GeTcU6WXteLl0fQU6S3/yV60SC2Icdh50XJ9HZOZkC
	 GXqhqMl8xpdrDFCI9DNsU2VSUWhUvwpxFMpd3P3a8/odoxi7phD430dp/MLvjY2WIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="GeWpyV/j";
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7CA606A31D;
	Sat, 12 Dec 2026 01:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=GeWpyV/j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797037416; x=1828573416;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=7pLHUO/mw+4rP8wjHEyqG4NuYKdGXVTWd1Ti3LjRMd4=;
  b=GeWpyV/jiy/EGisNUEFxepPZwazjfYAspoHiS2tQ35957xdGPwNwAlJp
   hy6soFfSLQRl0uYQlh9HArDPM8cOSqIPySW5bxRytE+VBslbgzEZ73Z41
   CuvpnRz2MP9nA8rgLHLp38y8DSglJewIvs0QyvvJoOTu0C2beHEVCErH0
   eD0vplK1O9qhysum83d8PFjj8BpWMXiZ4wxpyM81b/59OUaw5UURcvu0d
   /ljVjUirOZbNLFBDTtSwgRfKc/6rWD5R9qaGZUZHaSiomm3kp6R0tM2y1
   nBzJ3p0QqWMWslg57mHUCPsFcSi+HM6v5pyzadZ6sH2VS8vEJ/Fi+pZw3
   A==;
X-CSE-ConnectionGUID: 4dfzFaX4RS+bmKUampxe3Q==
X-CSE-MsgGUID: CHcKEVRgRhy/gywyCvbT/g==
X-IronPort-AV: E=Sophos;i="6.29,95,1794873600"; 
   d="scan'208";a="36749262"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 01:03:35 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:13234]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id cbfe1ae0-92a6-4dee-8aeb-5620a35e3649; Sat, 12 Dec 2026 01:03:35 +0000 (UTC)
X-Farcaster-Flow-ID: cbfe1ae0-92a6-4dee-8aeb-5620a35e3649
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:35 +0000
Received: from 6c7e67c92ceb.amazon.com (10.187.170.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:34 +0000
From: Nathan Gao <zcgao@amazon.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
CC: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge
 E . Hallyn" <serge@hallyn.com>, Shuah Khan <shuah@kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	Nathan Gao <zcgao@amazon.com>
Subject: [PATCH 0/2] landlock: Fix reparenting checks ignoring rules on the root directory
Date: Fri, 11 Dec 2026 17:02:36 -0800
Message-ID: <20261212010238.1210-1-zcgao@amazon.com>
X-Mailer: git-send-email 2.54.0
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

When a file is linked or renamed to another directory within a mount
point other than the root one, Landlock ignores the rules tied to the
real root directory when it checks that the file would not gain access
rights.  Such an action can then be wrongly denied with EXDEV, although
the file would keep the same access rights.

This only denies actions that should be allowed: it cannot be used to
gain access rights.  The issue was introduced by
commit b91c3e4ea756 ("landlock: Add support for file reparenting with
LANDLOCK_ACCESS_FS_REFER").

Patch 1 fixes the path walk and patch 2 adds two tests.

I found this issue with a CBMC model of the Landlock reparenting checks,
and confirmed it with a reproducer on a running kernel.  I used an AI
coding assistant (Kiro) to help analyze the issue and to write parts of
the tests and changelogs.  I reviewed and tested the code.

Tested on x86_64: refer_with_rule_on_root fails with EXDEV without
patch 1 and passes with it, refer_without_rule_on_root passes in both
cases.  Running the Landlock selftests and KUnit tests with both patches
applied found no regression.

Regards,
 Nathan

Nathan Gao (2):
  landlock: Fix reparenting checks ignoring rules on the root directory
  selftests/landlock: Test reparenting with a rule on the root directory

 security/landlock/fs.c                     | 37 ++++++----
 tools/testing/selftests/landlock/fs_test.c | 81 ++++++++++++++++++++++
 2 files changed, 103 insertions(+), 15 deletions(-)


base-commit: 9a4cba6130875374ce702a6f14f8e1c59a54df8e
-- 
2.55.0

