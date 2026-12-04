Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390619;
	b=ajK+HLsJ9iEPg8wNixwfRIs3AvGoN8tRKlKVPO3fuBvaDrEzttEzlRzfknw2zChD73wM
	 xwqzKddC5ct0k2PN/u+9cz99NPf7w0VNYlSkR/OMm8jcuOLdmfTKDFRcHM8M9A1J1zE3N
	 zXsfAT06Blt0YKrasJ2I0YGrHYkTWoGC6cgFmyqWTl8tJoFQ+++jgXPGqU2FW+VHFXNm1
	 qctHsXPBKnsykfEbofaFWY1o6KZle8W1bZp7wF+0IeFduTjN4LRwnI01M+27XjL7F5aBR
	 oMIVQq+8F9jFB0NjGAdN/a0rYhsC88Fi/XYwPkUvHyctO0QqFT/LREESIQud3QNhJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=VtN9jkoFIld5DrROz+I++MjIZvNZ+IEdJQh/LnXVVnSNyu34PKx3Arqa7iMPIe9B54T7
	 MRkyXCgnlc1bx/NJgFhQWo7T0DIGsT0fwk1I1096mTb+UB8iUJfdupwuvos/RWN7iFKYI
	 WznV8+Qet0IvHCP9iVBwQo72MiH1TuhGe/ZvBWlqtffD/E/DpcV5bb4VkMCrVKbkP6OHB
	 EC2h2anlUosWEPYjCcJOZbJwf4lx/Sp3QTB0MaO40Cxp660h84c+5aVOrN54KklTG+rdr
	 2Jbk8wAA5xeDcEmLovLt6DOu3sPuxnvTdoNqL98QXaPXinPhhRgV6OG13etQ+vJpWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E11D606A333
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E11D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so948461eec.1
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=mulYNQ8pVOqzVA5Z46vGVjv3SyebkN8yEHCM/h7Mnf+p+AJZZCQt0FrNDOF7ZtGYpx
         w/f7Bnz1mt1AdnZXFqp9mNWXTTiFdcS14Wt88UGZOcIUu0HZ8RDHLxkySdSWmNISa9Nl
         7sGNNX6gcI1C2o7qk34dr6pIGHzcEtY+6WOz3SpjK6VzLFUrZX24lWTL7eZ7kRHTlRB3
         yMjXFVx5Y6n8TN54e4H47suQvqQfFnP+tsw13Q2XzEj8XbBlKvPy7Q9Q2atCL17MMIMR
         EkBZgtGYBTD4uTzyqGv/SvQFKHAbY9G5Lwg268bJgSV/DxT5xvVx6gfrXQ5E/T+WlZAy
         6Rjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=DNIiQSu49zPIZA0n18xmwSr0YvhdtWFikTKcY8RerKU2K/I4vkPse8HGR9wqn+WjSM
         MhKLOsE7vuYrB7UMMUUQCMbncM89st3b2T6egYZM9uxl6IF5Zv3cN4nTD5I9ZjAvRH5v
         Z27U3AWmiJlzZgl9ARh4D9cFzOwfxT/7W7pnRvVrooRAj1yax9YGneAQXM1XZgrpNfhm
         cQcoRdybBJpC7v+lOF5r48QU7tRPP4UXORa1bTfWWr4y5NayXRgCYgNt2Rv57XwAXLCh
         YSYIzakyvTHeTGJPvmTcL8T2suCYKegmgXMbeejayfNiFUzjlkXelECF01byhP9YZwBR
         wlNg==
X-Forwarded-Encrypted: i=1; AL+hErERSqewiz2AMyL+uRc5bvareX9XxpgJNtS33QCcOf38aCeeW2Xo2yFl8gv0KRB8zXQakdTk0wlQB0EO5PvbQuiQJRuGAsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWPopq8eZlBV/rwYf1ILHDjZ9Fi9ljsA9+cmwqxHmG6hthnt0i
	d8LjyE0e/8fFxClyH6kAg5Rlef8Oz4xsSVB0O85mF6D7aflnrPv1xwM=
X-Gm-Gg: AZFdTZevBXBovKvtycOt0JAu91tfSEVx6AnKtFj28YjKzuviBBUE6ZI15JuG5KNcCUk
	945wZz5yQV0Z7d9NHH5VBkjUHQmJEGjJNY03CQORPBTbivfKizBrpzp6SRVQHd+K7jxrcgYmJer
	T6qrDQMEPeTNqp9F99Qn5rcXp96RBz2gfsS3M5Q283Ld0EBL9atfMHHqkx5L/7XHkcA4+Ato6/q
	MgPe+LpnDTOdURxtbInvblyrirk8fx2+D9fZ2PdowSY9RdWKC2VXAW5wGii0ggvl98vN0dGOchq
	tYB4kG3CGc/SLUXUw10gcpD1pDRI35yBZK+R6YVeRlSFgQ6qu0ULa9odMUOS+SvArhsHOUDUupZ
	DNohAgyNQdfy5pWSXWtWiH5hNgLuoaZ4NaS7AkrQBDYI8X5YZHuJfjpNiOfbU33sQbkcZzDPocY
	w5GgpbXA1d9oN5S97qpdUHUZXD5y5EU5OvLNkc7+ccb1dau2qJGxKC7FgiVB4BQRcpuarZLYfsP
	nhVFXj+Hcn2xR2T5gfGiDiAuVRRrsQ3ZQKNGxrBe10pkIGiB8W9Oj/SuFqAHmZTHmrwX9AFZ7TL
	XqZc+oka6MvY+g+WW94UWJkpCDyStVR02SzbIV8+XUqptYDCMiF+SuWaCwVhlQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

