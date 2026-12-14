Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282461;
	b=dYen45ySTtfuv0//UaboCByw/Neg1FH5xHsF+IsMNPI6C8+crJVRK3i8ZEenZftFHDIC
	 xjDzozaLLHYZyZPP9MywdMXwS9SXhluWloUDS0pZE6yEFWQ78Lz4XeNx6FsUAUne5nmfX
	 G8oHnyBgSHJTYc9ceFT8nF55HCfe2sHDpl9TpT65tJVnamBzXTVqzxfgAqMvJbXEyxn2p
	 +K4kJ2CJ7nTTNtWQgBJwa/8KwOXk7Aw5hAPwuaj0k4wMVsGVYZ2GvPV1OvthtZljq9aJJ
	 YBX6xBWadgTWqLmyu+e4c5Uk9UsBAp3buq2ahebfwiwZfpggNPaQvlz/qG6YQA9Pkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=z8Ng95z6vrxhDxHqW/Np93Xou+AIklemN4m8ejGJZpE=;
	b=twVQFEy3j/MazgveScMyA8/UuE1a0+pGgTwflzvBFydOzKMr+iYECLUwaJwhTOa5Fqut
	 Q5JWSxSuBNd6yf+4i+qB+WZv9tDyij0GhQa1y6dfzk97dkO5oeAwa9EpN9zC1APqUcbKq
	 BEADwQrUYiFMNSnJz40WZPo70fToijboTSyY3JDjw6jH0n/hZ0ZiPaJVhQPC7n8qYUrt9
	 GCj6jnag2NAJOZihD89bzruhtLYsbkx56HFVH+QBgZs/rVf9nMolBL04pyz4py7BtALbc
	 x/inJKG9WRKiWatQShTOWN9s4Uruby95iMNw8Zj+yvq9o2sGxp/3/3V9b7iOy5pBWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=R7D86ZMq;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E12606A31D
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 21:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=R7D86ZMq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797282460; x=1828818460;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=z8Ng95z6vrxhDxHqW/Np93Xou+AIklemN4m8ejGJZpE=;
  b=R7D86ZMqOK9TqjVuQjH+Wq6e0M7DuRmpxRIN6FfxuLcJ36eLmgzP6k2V
   ByEC4tJAoNMnD/Bx0D4zblmFUN86rx+btHpIU/CkhauBqY/iPM3dMI6Wk
   +Ovcyo/jCBpSka3bpSfo+6mA/vJDWUW0oK7Hw/5mQ9w2cs2ymI1zg1wP+
   Gpkmt+180KD4e6p6RuVf7uVUoJC6xKAajtF3bpkGAOaONc9UdJG0uEQYe
   duLVRMeDr0xzwKv7MdesZWttB6P78PEcNgolJPtcnckko4uNHVaWN6/0a
   UcXofkbpW+DqUjglgDp7oNBC5YV34gZUXDbTluC25hr+J3hPoGdUBHDWb
   w==;
X-CSE-ConnectionGUID: FwusWwRmTRG23/OsOdFuaA==
X-CSE-MsgGUID: H+MzlpoJT2Cjgk7bFClYhA==
X-IronPort-AV: E=Sophos;i="6.29,101,1794873600"; 
   d="scan'208";a="36939430"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 21:07:33 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:1648]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id b30d95d4-06a1-4d0a-a803-20b4424065a2; Mon, 14 Dec 2026 21:07:33 +0000 (UTC)
X-Farcaster-Flow-ID: b30d95d4-06a1-4d0a-a803-20b4424065a2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 21:07:33 +0000
Received: from 6c7e67c92ceb.amazon.com (10.187.170.39) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 21:07:33 +0000
From: Nathan Gao <zcgao@amazon.com>
To: <sashiko-bot@kernel.org>
CC: Nathan Gao <zcgao@amazon.com>, <linux-security-module@vger.kernel.org>,
	<mic@digikod.net>, <gnoack@google.com>
Subject: Re: [PATCH 1/2] landlock: Fix reparenting checks ignoring rules on the root directory
Date: Mon, 14 Dec 2026 13:07:23 -0800
Message-ID: <20261214210725.94466-1-zcgao@amazon.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-264857@kernel.org>
References:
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

On Sat, 12 Dec 2026 01:10:23 +0000 sashiko-bot@kernel.org wrote:
 
> [Severity: Low]
> Is the inner "if (allowed_parent1 && allowed_parent2) break;" at the end
> of the is_dom_check block still needed?  Now that the get_inode_id()
> lookup has moved above that block, control falls straight into the
> identical break check right below it.

Right, the inner check is now immediately followed by the same check.
I'll drop it in v2. 

Best,
Nathan
