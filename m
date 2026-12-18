Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582955;
	b=Dz9mWj91urPo8mmdZioCinqcDaDWyWXNHU0rMqzCDpZDDUwsMLeDRsqWWM6QLMa19tKh
	 4fzx4QRgoyU6iU6aaPF6YVR7oEEuTyt8bLl7x1A5b8CqfZESdoXsVxsRIrfQmCMuF6AVC
	 S1FXPc0/mmzMyt8LqYasFwZ7LbpIMVO+CL5oSkN6n4Do2rnShP1f5+05bDv0uuPVid0IG
	 9uM4BLKJT3PSFME/GuOgWS5a8qRhjwdJTJP9JqijkHiL78XAAm9GgfSTMncFACW5wQf72
	 /GRi48dzt+rQQGLtQmqJm+A5VOkWFLYlmfJVqg6XI5LRGswpjLmUIielJiAMGVwl0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582955;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eRZXaQ+gvV0PiYb5liAAAHCIuUKmQgSnvuSwZ1KuwH4=;
	b=akco7Or9lfU5rW3jbtJmV+4Sm9wnXZYn+ehVYNaf/UkmQR8AFam1awDbm8pSC/YfVSyK
	 U0+lt2g6eQCYcyNYZAWC2NlnJiuYcQwlu6xUr3qPlSEBA7qhSovSCUkqVtnkYp9Uw4Pi6
	 dNmW01zpMRMXwACNwwzldkL7BtlbKGeiTho0IBfUyWMLuXvN2xSncdgbbl1W5MPtmL5Yx
	 QustwI3Sfk1t0f1uTdkJ5+fTgAHzT2iJwQss8+j/UAqbX7ld3ou+VEf53XMrG/Ylz1zFS
	 prouz9puJIzefbgG9sT4c8wbnE5HT+kclmnz+D6KiyKQw4SWsvGZaCvHHNxmsln374w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOvHtNY5;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99965606A32D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99965606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOvHtNY5
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CY0i9cgnmw64gbCm8tXZdMxTPYgq2lOYjHT9oXS9iiY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797582952; v=1; x=1798187752;
 b=uOvHtNY5cXjzPPvvO554iY0LNX9xwjCXM7oK2WujihC+EkKjKCJI5lq5NeiwxEztT6uP9Z8x
 jYo+j9F2EIuCh3G69BkfvDYly7OgaMT6/oHyEaHoLmB1AuG+BUqtwaYNM2Oe22mIEV2DInk5PAt
 OE2muChViSE+0Pklv2G/rTdI=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8ae8f1f0a6d1d0a;
	Fri, 18 Dec 2026 08:35:52 +0000
X-Mizu-Trace-ID: e8ae8f1f0a6d1d0a
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: mic@digikod.net
Cc: linux-security-module@vger.kernel.org,
	gnoack@google.com,
	m@maowtm.org,
	ivanov.mikhail1@huawei-partners.com,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH] landlock: Simplify layer mask initialization
Date: Fri, 18 Dec 2026 16:35:37 +0800
Message-ID: <20261218083537.632613-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

landlock_init_layer_masks() returns early for an empty access
request, leaving the layer masks untouched.  It also returns zero
when none of the requested access rights are handled by any layer,
but clears all the layer masks in that case.

The comment about O_WRONLY | O_RDWR is outdated, as hook_file_open()
always includes LANDLOCK_ACCESS_FS_TRUNCATE in the request passed
to landlock_init_layer_masks().

Drop the early return and let the existing loops clear the access
bits and rule flags for empty requests as well.  This also restores
the initialization behavior prior to commit 65b691f84dba ("landlock:
Transpose the layer masks data structure").

Add a KUnit test to cover empty access requests.

Signed-off-by: Tao Cui <cuitao@kylinos.cn>

---

Tested on next-20261217: the new KUnit test fails without this
change and passes with it.
---
 security/landlock/domain.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/security/landlock/domain.c b/security/landlock/domain.c
index 71756c68d08e..4c0a0defb8fb 100644
--- a/security/landlock/domain.c
+++ b/security/landlock/domain.c
@@ -242,10 +242,6 @@ landlock_init_layer_masks(const struct landlock_domain *const domain,
 		return 0;
 	}
 
-	/* An empty access request can happen because of O_WRONLY | O_RDWR. */
-	if (!access_request)
-		return 0;
-
 	for (size_t i = 0; i < domain->num_layers; i++) {
 		const access_mask_t handled = get_access_mask(domain, i);
 
@@ -665,6 +661,38 @@ optional_access_t landlock_get_quiet_optional_accesses(
 
 #ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
 
+static void test_init_layer_masks_zero_request(struct kunit *const test)
+{
+	const struct layer_config config = {
+		.handled.fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct landlock_domain *domain;
+	struct layer_masks masks;
+	size_t i;
+
+	domain = kunit_kzalloc(test,
+			       struct_size(domain, layers, 1),
+			       GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, domain);
+
+	domain->num_layers = 1;
+	domain->layers[0] = landlock_upgrade_handled_layer_config(config);
+
+	memset(&masks, 0xff, sizeof(masks));
+
+	KUNIT_EXPECT_EQ(test, 0,
+			landlock_init_layer_masks(domain, 0, &masks,
+						  LANDLOCK_KEY_INODE));
+
+	for (i = 0; i < ARRAY_SIZE(masks.layers); i++) {
+		const access_mask_t access = masks.layers[i].access;
+		const bool quiet = masks.layers[i].quiet;
+
+		KUNIT_EXPECT_EQ_MSG(test, 0, access, "layer %zu", i);
+		KUNIT_EXPECT_FALSE_MSG(test, quiet, "layer %zu", i);
+	}
+}
+
 static void test_get_layer_deny_mask(struct kunit *const test)
 {
 	const unsigned long truncate = BIT_INDEX(LANDLOCK_ACCESS_FS_TRUNCATE);
@@ -803,6 +831,7 @@ static void test_get_fs_access_mask(struct kunit *const test)
 static struct kunit_case test_cases[] = {
 	/* clang-format off */
 	KUNIT_CASE(test_get_layer_deny_mask),
+	KUNIT_CASE(test_init_layer_masks_zero_request),
 	KUNIT_CASE(test_landlock_get_deny_masks),
 	KUNIT_CASE(test_get_fs_access_mask),
 	{}
-- 
2.43.0

