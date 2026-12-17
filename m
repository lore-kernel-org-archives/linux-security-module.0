Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527487;
	b=ZPMpiUj++b9u4DGopPOiqXTFZd+EI/WHw7HZPnoz8yuEX3A3Nexk2cOSsOpP719cPOfu
	 kiEQLkUOehh864ZzyBTKk3PMAi6JPyLspnwLSNkze/9NNVMhwN4sx2I9UdDn8LY76omH2
	 ENnS7cOXHAKIQnGxJLIU3uWquF1I5pm4Xz9P7cwXYWXUvxhAWglbKmh/W7FQPlQeoAIOE
	 u4aZEYR1iqkz4nO3BI0wBiABQSYYWTvk9T7ah2JXeZYI1sPvb+0ypefCNIBhEPs5YMDNY
	 9ifUBViH8CjV0rOx72N6RWwLm5clB/PKkh9WtHpiNh4xli+9FoqXipffK4YsZTqei6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
	b=PbxQuiUpEXWHV59eGDpe8i02ySFx0In3ROlOnYrDvvKeGUOsJXaRKumuTWkbpU9ROOv+
	 h/Zx23skqCq2XCWUgmH7qSmqSny2PNRBDg0K/4XMcZ1DNhnMRxFKo0EPfpZhaeKoswrZh
	 ekWAe6dxLgZtJG/kZhZGZG/bidUq5mmyGbHrKrtsInN6cogbSigoFkEVHoTp+3vcgYF8S
	 puXA+GaYwi0Y+9kO/DFvDgCr2Zzc7NjpHnSTqmnwW3P+oPUY03kLjLpC+taEz3x+Efttd
	 1hntyOJSS7+WmwZ/vzDB+40UQpu6cxWpquAHQwoW6PuUF5DRQz9tsd8QZfjTjOgrt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B4D606A333
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B4D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so561989f8f.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527485; x=1798132285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=WK1XkghAuEK6URUjyVoIJGpXY0DcL+Z297ITlIavKQoDHAss+PwpGc5OUT85TLsmoG
         n+8vV3l8O6PZE0Be0kWlaLzRzzN7qEB0mVndCRVQ5cliQg9+ndbcXdc5rwEvXyUgcyG5
         Ig4yN7G33HHSoylXeAx2hcyfN2y/G1+MNNIW36gmWlBfksLX8nsbjzXuYpnleOxgFZri
         dxEME5ZzXHKULgNy3DT5bWOpexkKPONjSYIGOqbt+04MerQprGrYx04DEnhYe8rRb2Qx
         MRSLb7kWYirwxmJ0bmngCb5TvxeSJcrRaaeWU/kMfrrEDCwOxdWvW+2XVg84D3r04NGe
         Ba1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527485; x=1798132285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=FkrPOmBACQrSsCgkX2+meNZsXfpU3OdDRthKNbfdobWx5Wy07ohFpGvdn6hh75XMNr
         GzPBKo6nszg9DZh/e6neuXvHtApmykA6kYTkLc0Rtq/uioSBKonT5vJexfYRfeeEfGQv
         qOBfHadilOhhlpEsnwdrecjiLGVdrBtspk6x6ka648SQBi7R5dl6x80OtPLrqstFrmV/
         nq6L07vNwW2sA1XjfByL3HKfzHyecqVSmkvYUjzqJPcnFddEGT69KUPylzcJDLuaw57p
         Gkw1/DqjZLrRqKRpRbfIUXKqYyNF+vYSTWsal5CCPnA6R8uusnfM5rmRyMN545YP90N6
         /zow==
X-Gm-Message-State: AB4q+uHb3dydRwnYNshwNBPFkfJKIk1WdMLA8kfxa0IC+9txMwMBj7XS
	XcaUV3W7addKnSHHQ9BPwvoKtkFDGezaiqZC+C1zi8XOEiNWxYWNvkAW3NoksA==
X-Gm-Gg: AZFdTZdBtS/JLdbvdBmz+vG46oXV7JXEDarK90e8HeKjLalIkHvgs8CULaAcZseT+BM
	npjdQHNsIP+tt27jkFVwy4WBa54SxFPS0PcK+rz8dzUURzmy1X6vLuxdFki1oqUyo+vZMP8bd8R
	4WMFFMLTex3uchXUMRowpjHZ79dMQNflaSET1SD4J0Vp8MecvXSPg4U96BRCsiD97QXBT2Afp4X
	heKN9A/X1ORzZAHPrNTKdwZIFskhHU9PNE9kTMfPcx9tvTObR+XtAp6TGHh+yTknxSpByQYKiNU
	mHFNg/v/q+AP9G/1b9VXOVMFVxokhnhuW8vcVLggVctGMbkNHgd3KW2b/1gkw6CnGMCxb3lmbR6
	VzR7q/ybsapHE8sIcvytsrJ3aFubJ1Xiqrk9uj08ujaKJIrXIxQ6F/UUwTUCM+Ftm/3Q/ZZy7hi
	+0l1+Fz6uMAA52LkvKGV+CD6s11iMEYMw24tVluHtHF86l5TuN+cviOh1A1Dty4WivDGhz/+S6e
	P6yyDwySG1Vy9XPPnaUF3SS6Y+NK7jhFwQQ/B5P1/H4nfN129RCrBGxpP6L2kmdZDsFUqSQyhKd
	ht6tzWopuSHDA0acWiTEnHlmW4CxNz75myTGBV77G8LayJC9FQlOtyUo+jEOVrHi/QfOAfNwJXI
	=
X-Received: by 2002:a5d:5c89:0:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4ec1f2a118dmr4318223f8f.36.1797527485409;
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm13334652f8f.0.2026.12.17.09.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
Subject: [PATCH v3 01/27] selftests/landlock: Propagate grandchild failures
 in unix_scoping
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-1-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

scoped_vs_unscoped.unix_scoping starts a child process and a
grandchild process.  Add the missing check for the grandchild's exit
status and propagate it upwards.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 5dc0debacb2a..e006dba61652 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -608,6 +608,11 @@ TEST_F(scoped_vs_unscoped, unix_scoping)
 		ASSERT_EQ(grand_child, waitpid(grand_child, &status, 0));
 		EXPECT_EQ(0, close(stream_server_child));
 		EXPECT_EQ(0, close(dgram_server_child));
+
+		if (WIFSIGNALED(status) || !WIFEXITED(status) ||
+		    WEXITSTATUS(status) != EXIT_SUCCESS)
+			_metadata->exit_code = KSFT_FAIL;
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

