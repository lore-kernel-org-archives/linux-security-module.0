Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195798;
	b=HOLiZ5MtoVXbwj7aOUMSxL/fXVYNsu8g52DZdqcctWKFIQ1hMPnPjT/W+Y0NTlMlZ/2N
	 VEsNj+2Ha/BM0zmsCdLaP0DaI6a5cm0XEkLZOgaD4Oywgn1sW2JrNrZs2DspTpnipaUFL
	 kMusp2DWpV8XzoLoUsU59JWJx0mAaAbbr0osAA6VgZACjdAF7uxo4+bm4JLw7CbZwKQyI
	 DQPHacrhfuEvR19CRvNDVSeXYrspt73t+GWGk+Vju6eRi0MMLSe3QWJcw2FGqnU0pHqWr
	 r2QpCgqY7/RU+qSE0bY5jWF0e89cs4JkFUVI2x5C7g6AwCpZxsg1mx6dpZlYTE4Iyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3bV9m2HMGmaCwO2iKbHIS6yi+cpxYoMn1NsouoZxXQ=;
	b=IDWa78CW5RZMDXA31D4XdF3kHeO2UjM+6YmUTOuO8WWmdFjpsj4uwSeAdMiWMpENGjZG
	 +Xur/vU7FPqGG8s5UspCm1B5iZ5y0MtpQ1bcFACwMRkYkyGVFZk0k/0oLdzT0yg3al85i
	 ohwbG+IfSLCE4YuKYV1jzYEwhVqgb7Kk4CelOt/GiiB8i027bOzO1ph2QKFU4v9kDS0cO
	 h7EbbSbLFCmf3DTfn2Lmz/QshULsUWNR9FJFKayBoaz6WT1tDafsQ586Gzgu0LSqTZvs0
	 P/RdmVokQjJ8iqliFM8w5Gh/ZB7FBGthAaOtsybV8ls2BK4lU8XataFtySXaafGh89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b3/3mqY5";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBEF60A2604
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 07:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBEF60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3/3mqY5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so130431175e9.2
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 23:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195796; x=1796800596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3bV9m2HMGmaCwO2iKbHIS6yi+cpxYoMn1NsouoZxXQ=;
        b=b3/3mqY5TUI2IOPezLqxBDZoSANFBemfTHMZMd4gyuq5pSlbdBXMlkBfjCdUbeK89Y
         NdKKsE07Anf0yAJGYNrttTMwP27Zz/o7YnvJNR/YxpsgKX34/o87F+B439q3BhtjO1yi
         EGiQgBuG6NbldREOScFUfnTN49HDkhWU08WDMCGEVYeuB6StKZudVsYYF6vnwuulquPP
         UfopCyTAMxsUPfgNebKJ/7SFc6E+yU4lpKtCfUEEouNhXs6GHxnqxtISRMSb2nRsnwcZ
         41jsgIN0Bse37NbKkvDZc5m6WnrAg+RCF48VJygTET1ctBqDV740Xt2WFpjoK9XAOBFA
         H5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195796; x=1796800596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3bV9m2HMGmaCwO2iKbHIS6yi+cpxYoMn1NsouoZxXQ=;
        b=TbSxvcNlxKGGJmIIkMhJc8ryRy8tknxdtZWn47p/jt0CSLh/+UJW4P/yTmPbuvx/8N
         lEbKSE3LAe5cwo5b0tbby+BXm7pxJN/2M3ucFhd9DXFaH1lzlBvjhKGVUjoP9iLZ/pGH
         YvgJiXTqlLGNZwxsp6y/91TKZVpYrPt9fGXZc8yNt5tsar8phXycuU97Mbxt9YTBDNd+
         cD8GzfeqH5wlM/DX2m3Zv7pc0owXNOjFUQNWbsAPa5eLMaWsvOO9WFEtWhxU4l47/gXj
         GN/7WKFoHtAS8F15LsXbSnR1n3HdGNqsGjJ6+qyavOnoSPv5P3gkcq9GfV7JB5uNguYW
         QFtg==
X-Gm-Message-State: APuU4Z+BcRkympKZw2wfG3BvC43c2vjQGhN4dVDR6KRiutC2lnu0mZMD
	4BCb4NWjckSehsz9gFOa+qMiRPCba0n2KGtWTb66NMdViMpPM4k59X+K
X-Gm-Gg: AZFdTZdffVYTVvAFGQqAvkVul0jPtvVMT3UJbU4lx9q9HefESdooPJmjaV84WxRGE0V
	6QSNNcJWMSibYADt5bgHiNt2H1juJYaFdmNzxS7Ga2f4aFS7oa+qFCwjz26EvkyljMKw52qcII8
	LDrF3s6oSJog69vAUqZ4AdaaoD5nizTg+7GeiQ1/e1MqPEn09IccPaZMnDfggYIF6lTk5VEA8DQ
	vlEkMHQSWnj+kJHln57LVzRGzu+RqP78mVx4TrJSC+DssNp689d2G0NkuGt9sI7MOndzl1TLgA5
	65JcrCNdWsSjByXJmCSiLq1Qyr3bYX4Q1S/lf1oyyXAFxkjzRt42a+h+L4IuPaV5WRqB+XMIi1/
	OOrxDNtqxZJr2LpxixqH3bPhZH2ugaFazToOispObeMPRlBfGNap2yB7ntsN+dvQ4LA5/Bms2WM
	MeFHRRvPGrkRgRd5SNkVpTMVDgOU0J1Tz9URw4cOzPLnPvFu/YC0OMsGq70qBoTCusPpo+bt0gI
	LCgeyvzxwmn7b0EMfFYGnNPGedFAbmrwWoStgv+KzBUFrhjekigD7esaxuM7ZFGzb2vdDw2Lebq
	wuB66EkrVVhQ7Oz+ysv5qWg5eE+A0kVX2Pb7CyIvo8Wl+vuE8/cNdOCHuo5NSPKty/LSOAbM6V/
	lQQCwyVUENxVwrnnYetbSsx51OIMFIzvWOcFcnUkp9mDKrBumg+me
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr713251915e9.15.1796195796039;
        Tue, 01 Dec 2026 23:16:36 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([41.111.247.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm741639395e9.0.2026.12.01.23.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:16:35 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: paul@paul-moore.com
Cc: linux-security-module@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2] lsm: don't call d_path() when current->fs is NULL
Date: Wed,  2 Dec 2026 08:16:35 +0100
Message-ID: <20261202071635.297-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <481c20b898f003247763475ef417c321@paul-moore.com>
References: <481c20b898f003247763475ef417c321@paul-moore.com>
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

Hello Paul,
Thanks for the reply,

>  static void audit_log_lsm_path(ab, inode, path)
>  {
>    if (current->fs)
>      audit_log_d_path(...);
>    else if (inode)
>      audit_log_lsm_inode(ab, inode)
>    else
>      audit_log_format(ab, " path=?");
>  }

I got your intention in your v1's reply, but i think that changes the current behaviour,
if current->fs is not NULL, then this would only log path, without inode, whereas current
code for example here:

case LSM_AUDIT_DATA_PATH: {
        struct inode *inode;

        audit_log_d_path(ab, " path=", &a->u.path);

        inode = d_backing_inode(a->u.path.dentry);
        if (inode) {
                audit_log_format(ab, " dev=");
                audit_log_untrustedstring(ab, inode->i_sb->s_id);
                audit_log_format(ab, " ino=%llu", inode->i_ino);
        }
        break;
}

if path is logged, and most probably also inode, and your suggested change only logs one of them,
Is that intentional, or am i not getting something right?
In either case, i would happily send v3 with suggested change.

Cordially,
