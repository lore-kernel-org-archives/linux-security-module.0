Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589223;
	b=DG+01kOb+kpQZ8hDG2oyPzrgAM4zh62S4LtKxg2S4UF9yOIij6jP3s5Loshl6JCUP5IT
	 hkJea0I0FtZJ631A5wFQKPWCyYERSsFZZ1dEN983yguCA4fBFpWtdiHr9Fw13b4CL1J4k
	 w3Fu6cT8eUQjjeSn2UeczCL3GFxT6QE9AfxChrooiMInouyChKv43ZGCQb2ChuvKEAIOb
	 YdP+tuYY8HoD+lCyu/j/5/H7EzLADlgtKKml5AWOqVxKJ+fYNUhJu6NMGbZ5+3X8o7mJs
	 zBaWNv68sNNpOmNarSl8FZdOE/qPJa9Jdq+f12iG3kqOy22h9eFLRpCDNhaC1AXdtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589223;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=YFxt39MPz8oysEv7F9Vcm9Chnq/p+5jh6pdUE1TO4uQ=;
	b=bHiprWCgpbg7g6RRYUkIrxhglDdoRbZA2Q0p9V55OZuFV+bfaObV0o48pwDHm9JEH26M
	 RTa1EOoG7zXrZYDB9EapQHPV2dnjlb4sMmm4COZkyCfFyetsDwfmjTi/S17ibIrGDeWcw
	 ym25zx3YtdcAcD3ibZfPqkyeutb2ZG5kq1VmQcbJ9U9zr8SS5nup0hEjFOHLnmwt5zbUD
	 j1Q8Gic01UE4Ts2PVOsflQyWesSt2HQpvtMnxG7EPyKM7Qz+jNvMu2wmvaKXI9pLjXDCl
	 gKRMd0xK9QFg8Ak5EQhJR0Q1h2SHsgI4rDRfa6L+G+LUW46/5xNvWX8FgH9Swrnv04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A68606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 20:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso1514314b6e.0
        for <linux-security-module@vger.kernel.org>; Sun, 06 Dec 2026 12:33:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589222; x=1797194022;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFxt39MPz8oysEv7F9Vcm9Chnq/p+5jh6pdUE1TO4uQ=;
        b=09zJduTh9b1SPT2QnvoFPbamSA9oEafxH/FwxwnE+g8Sl5FF96KJXxVzJ/vsvJ6daz
         CeZInUf8LFPcsB5zuCIpT1nNBgrHmzOdqIS+NnTBr+UuDG6mtQkFPpm1Ko37VDzKhWe1
         QQG4KODNN0Go2bLlP69y/XFQfKN0839Dlbo+wY5gvzkKqtuGpWaKKbbSb0yVyaHOXSoP
         o+htwe+1qKmEqsesGjpXxId1Dk5sRt9mRQ78GSQsaPc4qdal6QEcec5vwfF9Jz2mam7R
         K323v+QjY5O6Tw9RDFp9Op0L/9I0wcFcEBk4FdWEf3MdRQQot+1+UWCjClhpcaXVjKlz
         etFQ==
X-Forwarded-Encrypted: i=1; AL+hErHNLYaZjE2SxRnqQ7epdmvtHKRKTzlofniFBuYiFDrEob966zr5n2sf2c4dYLuJy/9tg+x4+39+NGsui1n/aSDzYqhRTTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+Xic7AhS/MnK7iqEOBlLwznoynsCmxdDV8zJeUA0COvrAx9YD
	D+ZDjuJqQoWdVmtLU2gTICq7kAi1fxiBfSqgM2xOgwWYntJTBGYnzVKuQMRZcq2h6U1UH0eX6bS
	gmv1n5fSHaaODA/owFIIxcVJTaMhwzt7/+X+OFXt6JXoscYAIeDcx2BtYHVc=
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3501:b0:573:6ee8:2399 with SMTP id
 5614622812f47-57f2073dd29mr8913130b6e.19.1796589222279; Sun, 06 Dec 2026
 12:33:42 -0800 (PST)
Date: Sun, 06 Dec 2026 12:33:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b15c6a6.8e7d6985.3a952.011b.GAE@google.com>
Subject: [syzbot] Monthly lsm report (Dec 2026)
From: syzbot <syzbot+list9ea6432da759e6243927@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello lsm maintainers/developers,

This is a 31-day syzbot report for the lsm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/lsm

During the period, 1 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 47 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 125     Yes   INFO: task hung in process_measurement (3)
                  https://syzkaller.appspot.com/bug?extid=cb9e66807bcb882cd0c5
<2> 59      Yes   INFO: task hung in ima_file_free (4)
                  https://syzkaller.appspot.com/bug?extid=8036326eebe7d0140944
<3> 9       No    general protection fault in smack_inode_getattr
                  https://syzkaller.appspot.com/bug?extid=ce678add490179a73d5a
<4> 71      Yes   general protection fault in security_d_instantiate
                  https://syzkaller.appspot.com/bug?extid=d8a69701a6e796ad5d3e

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
