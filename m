Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037416;
	b=1ZwGWH8mRZcx/P+rtpXQZRwgkZAgho/5Tjgi685Hgdr9AIVCvjgKtvIphmcL5KwBUP/H
	 914q2d34adz19L0EG/TGfWygPaFGXNJyhROgnZ5RJphQxu3yDdPP4chb1kAwgWx8msBY0
	 T09l9kKlyIQ0Sz1QptgYm3DPzFYn2ffkgpJksgTpl+kIO89L3fXDy4mbqQIyJQvnl/5LS
	 37sIOz3ZJW0plur0iDD4pz6FEpevQAS/2OuhTooAyuJf8japRNp14iPKhz0UVVk5SEYM0
	 81Hz5CtljMruMG0FvwFUNSiD8PlJZk8AuJz4gjNqxmps819ZLlf2guUJKcJJV3mP2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=acRqQed2jN4jujhJqLl/OGq8PzWb0QPAMicBVZGYBHU=;
	b=Xwr/JZhjiAahmvdeHhkcQT3qorfmZiIdJbnc076DxtB8YGwtpHK+87X20HzGYzGUb88R
	 ac6/Y9FkmF7x9e4y4GOtqN8Oh+NCMm8WjP/ntTdtcaX5cWpG1mEwWLtmQiIwdUPhBptll
	 wDQZ+nNx0VthYpDyedEPhd/ndMUB7FeaC8Hc2Hffeq5buFcnXwaTkkPy2JHEQ4R1iVQo7
	 MHdg/9rWQ2k45iEQ4C/21W93b7A6luf5ng8CVeIwQX/88du36HerNeBXgzlJPsRFzFVxY
	 kHZapJnyGXoyGAs8KucS8bBy45+aSZn+/a/FkoLfwBaI25zmzEL0fnFdAloBxpaY23g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="D79nGDW/";
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED52606A327;
	Sat, 12 Dec 2026 01:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED52606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=D79nGDW/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797037416; x=1828573416;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=acRqQed2jN4jujhJqLl/OGq8PzWb0QPAMicBVZGYBHU=;
  b=D79nGDW/nSFsSehslxb3o+acHiBc2F4EI22+Olp4ILYSt/qn67xFn4nT
   ObCz919BAOzLLpb/SdbIpb/nxkAUrj2qy8VZlcP8FB0iQoGp8FXUm9Scq
   aaSO7pudZizviI0NOArYaoML4qZZstZcc81cyY6Pbbyyejtq2ySPdKYv/
   2GTOD9q03js7d0GVdRnUQZtr+HV5/sNSVO7k9K7ngee+Y2on/KoX88Z+1
   g5EzGeJXlwFvLZ/CB9MGi/8AfNQ5Ea2sJSknbxhM8B4z78PKGwd+toyZx
   I1urdZXFEVBmFe0J0Dwr+ObP/s5iVcHNXGqzPXnFsjBqHdqJb7NhDO6+0
   g==;
X-CSE-ConnectionGUID: InR+69EbQMCTxGwghuH61Q==
X-CSE-MsgGUID: 6ZpTe4A9TrepjQx2SRuymg==
X-IronPort-AV: E=Sophos;i="6.29,95,1794873600"; 
   d="scan'208";a="36778532"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 01:03:36 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:27626]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id 75887806-13a1-4602-9b69-80f1004d6ab0; Sat, 12 Dec 2026 01:03:35 +0000 (UTC)
X-Farcaster-Flow-ID: 75887806-13a1-4602-9b69-80f1004d6ab0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:35 +0000
Received: from 6c7e67c92ceb.amazon.com (10.187.170.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:35 +0000
From: Nathan Gao <zcgao@amazon.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
CC: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge
 E . Hallyn" <serge@hallyn.com>, Shuah Khan <shuah@kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	Nathan Gao <zcgao@amazon.com>, <stable@vger.kernel.org>
Subject: [PATCH 2/2] selftests/landlock: Test reparenting with a rule on the root directory
Date: Fri, 11 Dec 2026 17:02:38 -0800
Message-ID: <20261212010238.1210-3-zcgao@amazon.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261212010238.1210-1-zcgao@amazon.com>
References: <20261212010238.1210-1-zcgao@amazon.com>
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

Check that the access rights granted by a rule tied to the real root
directory are taken into account when linking or renaming a file within
a mount point other than the root one (TMP_DIR is a tmpfs mount
point).

refer_with_rule_on_root checks that rename, link and RENAME_EXCHANGE
actions are allowed when a rule on "/" grants the access right that is
otherwise only granted on the destination.  refer_without_rule_on_root
checks that the same actions are still denied with EXDEV without this
rule, and that moving a file to a more restricted directory is allowed.

Fixes: b91c3e4ea756 ("landlock: Add support for file reparenting with LANDLOCK_ACCESS_FS_REFER")
Cc: stable@vger.kernel.org
Signed-off-by: Nathan Gao <zcgao@amazon.com>
---
 tools/testing/selftests/landlock/fs_test.c | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 26acf6435b27..1744a0191610 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -2726,6 +2726,87 @@ TEST_F_FORK(layout1, refer_part_mount_tree_is_allowed)
 	ASSERT_EQ(0, rename(file1_s3d4, file1_s3d3));
 }
 
+/*
+ * Checks that a rule on the real root directory is taken into account when
+ * reparenting within another mount point (TMP_DIR).  With the rule on "/",
+ * files have the same access rights in s1d2 and s2d2, so they can move freely.
+ *
+ * LANDLOCK_ACCESS_FS_EXECUTE is handled but never granted, otherwise all
+ * handled access rights would be granted and the reparenting allowed early.
+ */
+TEST_F(layout1, refer_with_rule_on_root)
+{
+	const struct rule rules[] = {
+		{
+			.path = "/",
+			.access = LANDLOCK_ACCESS_FS_READ_FILE,
+		},
+		{
+			.path = dir_s1d2,
+			.access = LANDLOCK_ACCESS_FS_WRITE_FILE |
+				  LANDLOCK_ACCESS_FS_REFER,
+		},
+		{
+			.path = dir_s2d2,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE |
+				  LANDLOCK_ACCESS_FS_WRITE_FILE |
+				  LANDLOCK_ACCESS_FS_REFER,
+		},
+		{},
+	};
+
+	ASSERT_EQ(0, unlink(file1_s2d2));
+	enforce_fs(_metadata,
+		   LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_READ_FILE |
+			   LANDLOCK_ACCESS_FS_WRITE_FILE |
+			   LANDLOCK_ACCESS_FS_REFER,
+		   rules);
+
+	EXPECT_EQ(0, test_rename(file1_s1d2, file1_s2d2));
+	EXPECT_EQ(0, test_rename(file1_s2d2, file1_s1d2));
+	EXPECT_EQ(0, link(file1_s1d2, file1_s2d2));
+	EXPECT_EQ(0, test_exchange(file2_s1d2, file1_s2d2));
+	EXPECT_EQ(0, test_exchange(file1_s2d2, file2_s1d2));
+}
+
+/*
+ * Same as refer_with_rule_on_root but without the rule on "/": only s2d2
+ * grants LANDLOCK_ACCESS_FS_READ_FILE, so files cannot move from s1d2 to it.
+ */
+TEST_F(layout1, refer_without_rule_on_root)
+{
+	const struct rule rules[] = {
+		{
+			.path = dir_s1d2,
+			.access = LANDLOCK_ACCESS_FS_WRITE_FILE |
+				  LANDLOCK_ACCESS_FS_REFER,
+		},
+		{
+			.path = dir_s2d2,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE |
+				  LANDLOCK_ACCESS_FS_WRITE_FILE |
+				  LANDLOCK_ACCESS_FS_REFER,
+		},
+		{},
+	};
+
+	ASSERT_EQ(0, unlink(file1_s2d2));
+	enforce_fs(_metadata,
+		   LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_READ_FILE |
+			   LANDLOCK_ACCESS_FS_WRITE_FILE |
+			   LANDLOCK_ACCESS_FS_REFER,
+		   rules);
+
+	EXPECT_EQ(EXDEV, test_rename(file1_s1d2, file1_s2d2));
+	EXPECT_EQ(-1, link(file1_s1d2, file1_s2d2));
+	EXPECT_EQ(EXDEV, errno);
+	/* Exchanges with a file in s2d3 because file1_s2d2 was removed. */
+	EXPECT_EQ(EXDEV, test_exchange(file2_s1d2, file1_s2d3));
+
+	/* Moving to a more restricted hierarchy is allowed. */
+	EXPECT_EQ(0, test_rename(file1_s2d3, file1_s1d2));
+}
+
 TEST_F_FORK(layout1, reparent_link)
 {
 	const struct rule layer1[] = {
-- 
2.55.0

