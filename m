Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527497;
	b=5UdulwSwHCAeJfXh38ALr1Fr/pvxY7AdsoMBge2f3augNHhAJhF0PjZIDycoUZJ1l8Zg
	 vq6+47AP0vKhzoamRMrsI6ujkJgqGTL4UKv+gS4ilsgg4NWEqThiwdgLtjaOGqh7PiXGx
	 gTW4Bk4qFqGZ6rdhPaDA/rEKZC/KU/dy3JZkEQitVYeyNaq9NZkrRVZe/RlDC4rv8gLB+
	 Q1IwS+fiEmYzK3IVknghTupGAbqQO+OKwnBm9VW8sUIiOW4+XbPjYxNQML4Pa/fad78eW
	 WryZfvA+6B23GYMjnHPa88dT6ve2SAITbh0A18rz1wxMbpcI08LcnnA1DN7y4uFNEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
	b=Lh3kY76xUK08UFHMP3+yMt/8MZBidPyHQKHMxdUDjJIl7mAjaQF1y9zuG1O5pm063A06
	 VkSwg2PxwwRQIfAhT97/pby7irVSTS/ctN9O/nOYJW96DwB9Ks/n2fa6PZYyfXo83VnTM
	 ODKmuLeAz2+scoy5J4dDz8ywBkIVVFWxiGSBrP6UL8Impx+kCOmbuLvUUxnxZv4Ev4+Xb
	 e2o4r4i4L4kk+uLNF0l4ocapG8lQ6dfxU7GZKu4FerlwZaBzZrQj2eMBAj78UhzP8gOl8
	 Mq02wYurz3K0dZwjAHO6UuAfAT1/8OnUnbvNWjVW+bZK9gDsqgKrPXsVrCaZ35zR0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B09A60A2623
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B09A60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so8863945e9.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527496; x=1798132296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=EXpUmI5k6tR+0zkhMSbKZZas7WZIfsfWJc45o26Ctu+FJUP/abP4GW+5QD/8R/0gGu
         4GVukXPYUa3XtYK+BAqzJY2gGWDz1pEB5eFOEl0ptIy9Sj/naUQMB9Xf34xoAd3hq/mZ
         4LVgCD+FqwFX4mrzTxtvsl+KCEz04q30nd9aIkdDiaf2H7tr1aLN8VbJoyOvgXfTMitd
         XjKjc+8QYukCDMx5EbtpI570SqGOlgWhjhE/8eVP1jitOdXOLj6+5ge7wewZgM7Fb1r5
         EeMqVy05S6OtOGhdM/pgxL3dEWudCT0kgEpOj9MkQyXWub2CkX6lyrhjD7IBE4hduMXq
         HF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527496; x=1798132296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=y8mBuZ+4zjb11duck74WGG2f6L2AGoFgFaIVfiApvp65RC9khN8f5wP7Aia0RVC/D3
         CM7l+4g6+pLcW/T8W7gp5Al/w4FMGxU1DbV0HNBGnR18+JfXZCgJOoqR3hPmgjdOWn+I
         2YoMtWbiAcGOHnQxp7nS34637co5wut/gFjtpaVc+ILpxnk2EuTr1W9swJ3W6IvFxyju
         eoY++ZyVjlm5SyrC8gLm0FjDWwsTDBToJQdCHgB392EnglwWD0ZQ7XIFKOrNqy7X4KvM
         TfczjoCt3RXX89Mw2eWvBHYJVVTZ55Z1eBlj9d14/N2gtCBlu1ZdEeEov8S3jiLzNin/
         01pA==
X-Gm-Message-State: AB4q+uEdu8yZl6UdtEeOB6wcXDHhP0rM83L5cHPhtMWTfqk46sTSF11g
	nE+FdVxvffAu5G5Y8oW68mn7lJik4/X7W82vjCU+NT79bbP54lgfgGAW
X-Gm-Gg: AZFdTZcUyYPXt158ybaXoyAqEdq226btU5qg8wLGg7MjU6HPBhBcOflGEs3y7WI3bSv
	bj+bn1lbbZS9Vlox+wcQhsmAGAZ5MLyAOO6xJPZCiV5jgAOBPp5KqHlILL8eWqug1gEY6jyJv8E
	v8jyl68GP9+IFsr+D6YlJGkfUwowdRyItlHJBpCgUpyEzHJK+Qib8kfzqkOVVGkadYQv4vLM4VK
	pDnfRNiH453tmW48HdA+mxBrygpA4A5FbOnTb56h5MgGJfVkrB7TGWjrZIPKRCll722TdWHIOod
	pEoIPSnTJynZ5oI2/EK+ZsCcO84I9xwGBlU/1dGTJARnCGv+ECmPlm6iePoPdc6qzboHuHecq3v
	SZior+mgYZUK97hwm5OB9BmzAvb4oayjISpZbD42FAaa1D/3TfE5VX10SxkCJInI6FFsJKqP+1P
	Dp9PyIN73RKTavI+UexhX82QvCpgofvlo/jFXuJ2FlzdxLN3LYPP9zOBpkF2qLJ18dGDqFlbQOx
	LGSdzt8AYuzaoP5K60kldWHwDMCfv/JvFJAD5xWjptJRwmLdjQnCOM1J+hI+U214gXTeP53J0Mw
	JF90TqTmZbpdqsGuQqt/mYtZ7iXZV/uuZRPu0Ze5QctzMrmbuDK1mCM9kLtQ3WeY4O3/4rF5mrw
	=
X-Received: by 2002:a05:600c:1987:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bd9e0cb125mr47863455e9.20.1797527495586;
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm145136185e9.6.2026.12.17.09.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:57 +0100
Subject: [PATCH v3 07/27] selftests/landlock: Fix the ruleset_fd check in
 empty_or_same_ruleset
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
Message-Id: <20261217-selftests-refactor-v3-7-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

ASSERT_LE(-1, ruleset_fd) is always true, so the test does not check
that creating a ruleset with an empty handled_access_fs fails.  Check
for -1 instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 48c1f896dc9a..fb7db4e1cdf3 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -1456,7 +1456,7 @@ TEST_F_FORK(layout1, empty_or_same_ruleset)
 	/* Tests empty handled_access_fs. */
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	ASSERT_LE(-1, ruleset_fd);
+	ASSERT_EQ(-1, ruleset_fd);
 	ASSERT_EQ(ENOMSG, errno);
 
 	/* Enforces policy which denies read access to all files. */

-- 
2.56.1

