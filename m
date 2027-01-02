Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798893331;
	b=WGPWbtHWVc27TUKTo0uLJDSQfW4pYpx+xUqb4/owm5CTQDYU44FCJeEk0ZskxuJOEeFW
	 8uTfOvIHIkH7V8qtE0L8OxNY01a5cc9mwHMhtDg6Infq4iTf4ZeUnVkESUPTIrn4vb3UO
	 OOQm0Ml9xMOWOLcNkAEPl1SX2rOOh4zLyqzfWYbHGlvCxHEmd52hTojt8oY7UB3vUULtX
	 F11WlSdOidlOdexiasdo5xrns2/SNY2wlA4GFf67R+o81SnZ6SusWXe+oXqBJTMQTmaBi
	 LuTdoeB+gzXWl6iXrP82tXwjI11YyQ30qOPLXErZsQZDbcbTRyuX5Vnk8YBccGOf9TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rhJWiC6dHxomxdsS6AmHWSmmjQ9KSa7j26t2c8bXhsI=;
	b=C85O4nP0M+tZXHzreysW2dPZVAukRdiW8gRBaWWf2inI9Q0tQthnhDmeAurl1a6KxXSl
	 9mWYp/EsOSRQc9n8f1sEwm/NSjn9yLm3XrJ90HvXe1ZtHF6HWeTSVAxkmCPdPkz/uB5E7
	 vsCH1iz5xHBc+3JkEbi74UCHi4HYWwo2EJeg2L0uD6cl/D6DY2m8aBnzSWM3BAo90GA9G
	 GjFhOqH/BHMnCxFlv2IrhgyUQ/wpM5nsVircWIju0lkX03RBIlAv0oEjApZn4yvhg+ha/
	 gCI7uQTyNpkukZpvp8xcKjfR/ZmRKn1OuTCoReXIWXMTTsLNqMciEcfRK2/G4pLo0Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BIup/qmC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF7F606A31F;
	Sat,  2 Jan 2027 12:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIup/qmC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798893330;
	b=dH2j3r2rSKiOQHdyb/dbtjrnfnsyqBMNaQBLOJSShuvNZ08zvZsQgLhEs1uqe3P3g8zy
	 8hJEXTu9R4m6coSOdqEIVR7viZwv03wzKJwoXNyU6pssd/Bv4XXt9mm4g4pR0H36fjKJY
	 OTmF34wueixZ1N1Mi3GD9Gw+k/EMAQYNs3XXGM4NYHRoJhBB+nt5XYfdzGvUqhTnEYeT2
	 +9at1+zaLuNT3jiHqsWz1UJVUPv8MVmk4aRgmw85BQnv3aKap5RPPDVF1LnYK4Kd0k5kc
	 r9Ir92j3fe9jVshalB4YfbTbjDiqqwZzE7+GnSUvYc2H1sLvRkSqV05i6yCwwH+JxtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798893330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rhJWiC6dHxomxdsS6AmHWSmmjQ9KSa7j26t2c8bXhsI=;
	b=xwDRvIMSmnCJ4+WZr7xeNPEy6TQTzl+RXqFwXTjFVnWh/aOxyZ9cZE/p5q9M/jsYo7rt
	 FaMC51yiqXDPVFb4cK6MSqtircnh7/viEqpvXJhNWCRS2d8mV3zlna9pVflHdsRKrPIYz
	 sTnh+NdZE1n9W5d8m/ps6cDGOwmQ2YKt6DFYnpj2yFnPlBwJj02W+xeWMWHjHvsrDykEE
	 UAhK3+KAmksR71eNMXpVQOxsLORJegdUVNmEV0kHpptGZI6s0yiSGNprGKi1UZWDsLEDi
	 8hW6okcl2ukdz63B0RqK6xkTqHy+BQRIj9oC+n3EELX0ZnPNYN03iQ834Rp/mBJcC1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A0B61F000C4;
	Sat,  2 Jan 2027 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893330;
	bh=rhJWiC6dHxomxdsS6AmHWSmmjQ9KSa7j26t2c8bXhsI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BIup/qmCQv5tuA95qKusAqq3scjeofEaYrllGlgtOEoQ8de1Dqo4HLAq1938OXH3S
	 9HHinYa0/AQgwVOHGbrPp2N/KshthUCbqZsAvsY1ADiGH8XWnNWpfA14fHZpjQQDb8
	 3fsCW3RQe0napt44RcU/f29U9IQ7bA2FLBAFJgutNF4Zdq+2qmW2b4FXOyV2yNkCvk
	 j2AP/+wlVMPHyCkLNwvru40q+rP+oO9CGNzSbjsG5gncYnzloeWtp9X3zHcMmjy1ma
	 44cgyNzJpD4gXtKYvXwGxXDigGd0rq3H0w5Rn9bb3xz0h5o7slPhiE+pCFMpoUgE1W
	 fQy8gkbEyuvUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9765E59595;
	Sat,  2 Jan 2027 12:35:29 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 07:35:03 -0500
Subject: [PATCH] selftests/landlock: check EFAULT and EBADFD in syscall
 ordering tests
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
Message-Id: <20270102-selftests-landlock-base-v1-1-cbdcf62d9452@mailum.com>
X-B4-Tracking: v=1; b=H4sIAPbuOGsC/x3MQQqDMBBG4avIrDsQR7DSq5QuYvJbh4ZYMiKCe
 HeDy2/x3kGGojB6NQcVbGq65Ir20VCYff6CNVaTOHm61gkb0rTCVuPkc0xL+PHoDdz7HiHK6Ab
 pqNb/gkn3+/z+nOcFZ0/+m2kAAAA=
X-Change-ID: 20270102-selftests-landlock-base-6a6ecd2b0823
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798893328; l=1899;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=+hEA0WI/Kpa6Hk6/Ava8FUb7r/m29gP+Ruil8JLF3YY=;
 b=wfZdMK3VmvVObeNQ4BbT/Wzg19067M8SHTYzATb9f7d+9VBp7uGoAVs6c5ce+DUPLPIyXUo7G
 lM4RWGqm2oED4FiD3fHWrW/WAP1OpNhNH80ReW5esvxRUIZymujrbqW
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Verify that landlock_create_ruleset() rejects a NULL ruleset_attr pointer
with EFAULT when given a valid size, and that landlock_add_rule() rejects
a non-ruleset file descriptor with EBADFD.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/landlock/base_test.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 9a1d5b8aacb89a11f9d7f1778bc1806d32b8f341..f465bd70207f3a5645f6d0c829824bc7e6da7bb4 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -193,6 +193,10 @@ TEST(create_ruleset_checks_ordering)
 	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, -1, 0));
 	ASSERT_EQ(E2BIG, errno);
 
+	/* Checks invalid ruleset_attr pointer. */
+	ASSERT_EQ(-1, landlock_create_ruleset(NULL, sizeof(ruleset_attr), 0));
+	ASSERT_EQ(EFAULT, errno);
+
 	/* Checks too small ruleset_attr size. */
 	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, 0, 0));
 	ASSERT_EQ(EINVAL, errno);
@@ -229,6 +233,15 @@ TEST(add_rule_checks_ordering)
 	ASSERT_EQ(-1, landlock_add_rule(-1, 0, NULL, 0));
 	ASSERT_EQ(EBADF, errno);
 
+	/* Checks non-ruleset FD. */
+	path_beneath_attr.parent_fd =
+		open("/dev/null", O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, path_beneath_attr.parent_fd);
+	ASSERT_EQ(-1, landlock_add_rule(path_beneath_attr.parent_fd, 0, NULL, 0));
+	ASSERT_EQ(EBADFD, errno);
+	ASSERT_EQ(0, close(path_beneath_attr.parent_fd));
+	path_beneath_attr.parent_fd = -1;
+
 	/* Checks invalid rule type. */
 	ASSERT_EQ(-1, landlock_add_rule(ruleset_fd, 0, NULL, 0));
 	ASSERT_EQ(EINVAL, errno);

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-selftests-landlock-base-6a6ecd2b0823

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


