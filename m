Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595278;
	b=a9vem4Cyc66mdKEl2BJvrRe/1/F4xjA+rDo/I6Zj/jqv3UVEK1FuB7zJfu7btajQ1xGx
	 KFKClaZLoENocgjnis3WmDbm/9Aa5E3CcE5oCO8nK9yfslc19z5XFSRw+FJ8TMgXGHzf+
	 AfHY2LA42MQ/BXBCuNcwdB+S4Ym23b9hK8tXjnltejnrPOlkTRDfHuh/NYwwIMIObY0xQ
	 YBAZdz+VYNYsOPoccAkKcqajr539lAFXH5t6lfO1keGrD+e/0hzZ7W2JRc4f1sUf1zctL
	 tTqjWAiELfB4H99rc2ISZUxLttfJf85IkocJPnxjTiOyHS0YHN4Nd2U9cKjrg3U0nXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
	b=z6QBHE/R+jT7uhnPV8PmFnIr+QXqQ92Dqrd7sTuGEGtmG3+2rmrnzH6jnbONaYnAErph
	 gPMicdOAwxgWi7CXovDsRpa5m+EyVN4njHDIxgWfMuAZIld04HoyU7Vx+uGjJnKp6Xyo8
	 hTeXzn2K+zexKQcdUxlFHhB4hlF9nFMY/1kjo9P9oZH9Gp7oV6wjRECTUzRaRGFwpOr/s
	 pAuS4rYcqvKTokzgwydEGzmZ2WOAjUKeU/PA/Xl4wZwPg146z34CO+S7jnLQaiemn59fK
	 QnYXAAskamWylSmLcP0tPaDlveUTPooTlYGjnl56EIveNinX1D1VxnYaPoaNKzA8e0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5AB606A32D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso2639704eec.1
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595276; x=1798200076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=ppd8Aeb1PBwQrqSLqm1f8bPlft3bQqutUH5zusJOSDMgjxPl8/YAOzg4J6Ob2Ci0+i
         ueWFON3VMAqrjxyHvS1SHOKJygXVLiYpucPTtAuA2SyEAym2uBgirU4KvlTdCmtXsw9i
         uvqmT3keOLkk1BeY+CbmpxckwUmI9mFxiW3NhMkuE4mborK+pPhQc36SLayOzQ6MmidX
         VPtgNHqOMOlgv3xgIkUkJsIJuhVv9nGZnCUX+AnENvawQgP4tL7Ym78QS7d1xe2lqsWj
         HK+NsFlEjND4YJQYSx4AyHkA7uZH9+yEzXzrhcuRXQtmOuaRjbQ8YMdDQK57xziUtLn1
         QdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595276; x=1798200076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=E71h4wD8s/y0L78DBAAeU5YD/XdvEGul/vAbvKAm/fn50bzI5/EWzDoUK/gR5x9493
         m0IArcjbtk4vYFmuhoLkx/87H8Y8+J8ArB3QPQ7eDkaO/qZh9VNr3v8k4n9uVFkrSBAj
         gcoxj9/8rHh9JdAHv0gwIc1PZmF0C04Gpa/GV2yFFUAVJVBCyky9uQj6EtJ+rfmmZvaO
         5DXu4LT3oxnaAkq8FEh1BQN08tZYJlmaPQvWhPU41EVe4c3dMeSCjrvA5jvvGZt2+DpT
         P+0cDq4m0WOhUrXot2ifc70PAwfMHVpMByxx5NMU3m4N7xViHBlNXnZPTAHhD1mHMi5G
         JLYg==
X-Forwarded-Encrypted: i=1; AL+hErHIdc+p76eI91NmpXb+otAp/maaAgwBrU3YfmztnSZgtUz12BaZHm+61vMZMmwVVF2dzJRthAvlWi/wZhxSaHL4FaK4yTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP/E9CLo1K97PEPp7DBmeej8RCnFf1Rkz/TMHufwzgX3oqQYZr
	1mOqbN/rEEvFkDCf5JpuGqp4IH4gBE6NIu+H7ECrn84zymKHwshS31yHFFosk89Lv1Dd
X-Gm-Gg: AZFdTZcKlUkeVFyikRwW8NRTTSQji/J/R9k/Ix2jfheas0xU5gmkVYDaE8ltlWyPbif
	7Cf72vGpLQ1Gh3i+KxlR6v/RZjXIC/sgVfYuKTJd3AiK2bTcSbc2XQXTUihmkQ1mkIWcvPDMuyB
	tsVFzMRWlctAtFTFmZX6jOKN2uPWOGMpllxc9u6d1rx7808qGgGMxPtsu+4DmtwjQFFUp+6rjrh
	Ky7dKo1IFok+Qr7MEbThdkD8SjR/Nr85/MQhHeW6os0QaqmoRtJPd/E9Oa8p+ZMU0X+to04GWeg
	8Mk0TSZLP2Bh+BP2ukCC+iUDlGnbh7kU7YG6myfeqDPmt75/+bYWNWuIaV1i037CNdrTdkmwMwv
	Ey1a2gK4B/ZzBfgc9peC2W7g74Perj+okh0h77i20f0/DfGtT1SYQOStYErFG4JjUzG3q4OdTSy
	55+EnW4I18NJt4mYsVHcmNzeEaGtnUuxMxLokOD7bRlj2wcaRP9ucIcqiS8wXkFJWRztED5BPiK
	tN2OLiIXKAMiB1POAruNzEvJaj+C/ZCg/jI/KeykHNfqK5bXniPnzmP7gEM2BUYeAuYaXyxM0dE
	HfTLQPLJJWqptM98eRIFM+7mTyDf+3Yv6TYnRzqEX9RjBP7PjF/wm+wCfST7nXAhCxRzo0e8Ort
	yu0Ym557DeY049+59TcoYZu/6a8LKRclislu0VgcT1ap6Nkj5hrOnGn8pUne6vkJxwQL44dgcca
	gGFYemQ3LF7FBuJ5e71bo2oXq8aIGgm5QLoaPUhB5YGYrZBlk90nY50EC6MpA+ZZCKnR7Wl+SkV
	LdQgg==
X-Received: by 2002:a05:693c:2d8f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a725a1433mr6997306eec.9.1797595276177;
        Fri, 18 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.01.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:15 -0800 (PST)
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
Subject: [RFC PATCH v5 6/6] MAINTAINERS: add an entry for the Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:47 +0530
Message-ID: <20261218115947.11385-7-harisudhan@armoriq.io>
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

Add the KAP maintainers and the files they look after.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8..0946d151e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14118,6 +14118,16 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-keene*
 
+KERNEL ASSURANCE PLANE (KAP)
+M:	Ketan Bhardwaj <ketan@armoriq.io>
+M:	HARIHARA SUDHAN. R <harisudhan@armoriq.io>
+L:	linux-security-module@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/securityfs-kap
+F:	Documentation/security/kap.rst
+F:	include/linux/kap.h
+F:	security/kap/
+
 KERNEL AUTOMOUNTER
 M:	Ian Kent <raven@themaw.net>
 L:	autofs@vger.kernel.org
-- 
2.43.0

