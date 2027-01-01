Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762639;
	b=hjTtYjut6Rouf+gTSnOrTQWjuz4xj8B/mX1h+8g++ahTbnUU8sOvEFO8luNgz84VRmqt
	 Y688J5YSZzkYyvIcK7RpIPmJfBzXOIABYI3kspvvNhw178GyKeO74w3LygbP7I3OCdE4Z
	 h/EnED34u0EDBaDRvkwzULcoF/ItSCWrqUSZ3yE7KEWFuAqC5CR0K29nmq/wuPjIncpkB
	 18hzt0vVUQtSXEjBG6+gtS1/sYKOyAhuz062vMJo7DeXNmC+Wh8y/FR6/FFm7a4yfK9Nc
	 Pi/cYMonM0ynHX+MOKeVzFV/A32HVUC+pqUDdMrkgx9ADH16GohggbR5WBN6HaCT8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
	b=f5NOeHJBcH+OdmFDMZjXV7+5mM3zw1Y8pd/REDiWVoUn6ZXFsQoxdUjlgfvmtsE4vEBY
	 2/mqayctyWKGBLtqr9KdrA0UvMMhi9S1JqWUlEbbpEsmZdXvix6MytyKD2i4GO8TV6Clm
	 u9TbTjAUsjrEvRkYF++xktPerNIyLzrJ8lN+xr1i7lcXgS6GsjQPKQPZKmJkJeKZPAX9S
	 kZNiwyjKUDnoPQMAvw0VEmJrsknmxpbopkTSC0YsxJdqLVNwJfM0p20079JXbtu6Q66K6
	 +h/WyEDj1Uew5bvQ3M6FbmQFeyDiJ4dzldYs8VzhyRm/lkS5VK5yuMPUjqTEvECb7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yYkjw/I3";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323B9606A684
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323B9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYkjw/I3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so49546595e9.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=yYkjw/I3G8nWlCdXp9ga6Y3Col0OQkt8jedSD7txK/SgNCXbKkPm78UuSRxSbayQXa
         gRe3ohA2NjCLaVip+jfqZM+SPlQY0KgdUWOFj+amgl1w90fdLd1AtZ5hlQb5uX/1aFGx
         B6MFUGC57Ana/tORALmnQYz16AwgcczjKSNoRwYSFLPG6MesXqt9pzyHgTQnoqqv6jVD
         0b6xqe4Zo2H/hNTJ/kCjPcRm1i51Vx2MTqInoT+WGYUHVNvEFyKT5oEnej5EEKagiIJI
         XyTFznaW5GxdObHqYxybxADxIFnuGTRKbAE0NrD0Kaf6494xXOmEoKXeWWHVSOr9/Jzp
         HvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=wmRHXMPPNxKCAdMfxzhOVnAU+lIvTkeY8ChuN8tuSvgfp+JQgo0mefEJpEwV0Aaigx
         KvdpJyy7N2NfCS6vTYPPqCSc6s7JXMUpnX/7ZxIMY9mooX8OrR2660BbA3Iow/5B5Y5y
         O99FhSAB1CRqxObSIIyMCL3EF5a3wZChJzTHMfuxZoB54b7DE8XvIGOdySqoNVnPLxOi
         EsoL82LW/dTPUC4hipqmJn4KPS0KdrUb9VBYM45gg0oO6co/jw596V6nD/Xbp4WlVciq
         kvCURVZvY861l+Z8KMNzP7cM5FvjQln3jWyIyIu5eKezsxAJ1Q4qjcTfa0XOHVzgtXBV
         DsVA==
X-Forwarded-Encrypted: i=1; AL+hErE4AkBDs1ET/iKbeXo78E2eJFW5B3F19GPgR4aSSIG3mlWdW290Sdri07hQv5d0xKebVtaJBmTQ9ofF2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGxTsERjLo4rtGjkY26xwzIRleWctwDhv7bw5n4a14iUrR9v3oi
	4CUhpxxgwZ4YE/VRyafVSOwO4eJMNtQIiOKMXoM3lO/H9uT+0ftCCC1o
X-Gm-Gg: AZFdTZcSuN2adsAHkkC0tZsIAuDiiqWnXf5UUMqcit0td5GWjyN9ORunv6GsUx31Qvh
	UjFle27ckmjqvu3zpyEiKxXS7zTeJavCBsfGdQ+I9Q/SHPChw+3lGbhApCpjcGuc3ME30z1gKKn
	hhbEfPDDGIuEJwaBgsx3Mn8ig+x4WCbSs0OH5KJ6F4+3H6/eoXr7xzO89xf+B3hY8HiiMCVoHX0
	EWyDPhwjpp65acVlCvKtWuCRPfg6YUhxdG+absxke3bgXDewvgf35JgZifxBgmr1WYsSo5nmvhc
	CCD2VfsIkn3xf7GMxSLEpaVTwDeG1uo0i8gFOW60srDq8/gjxBCeHwqzi6Lsb5t2wKUE6Py0Tur
	VexOvUU2ly1xvtPBcDkYn8sLN1r3rDyUi59pZ+vfOREPajLhRt8gPSk4xiezjvMx/FMwBoNRK0x
	VgXlPHDxB+31J+IrPH47qA+8kiFMKOGBSGTNenwEIltCeda7PXgdJg3vDOi/SbbHuCjzdv4ZoDV
	kqHdB1RwDEQLhuLVeFqYfOfrP3i17O8LXHe8RfXcA5QgQswMxPUgSf6FYeFSYguVIp+ETE6aVOk
	RfT4f8N8GFt2eGfoSPZmQi4T8Y3B7nsY7M8B+68dST/QVFupzMsDW8Hz/w==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Commit afbe4bc252d9 ("media: v4l2-ctrls: validate HEVC active reference
counts") bounded the number of active HEVC references in the core but,
on purpose, left the ref_idx_l0[]/ref_idx_l1[] values alone, because
userspace may use 0xff for a missing reference. cedrus and rkvdec still
use those values directly as an index into the 16-entry dpb[] array of
the decode parameters, so such a value makes them read past the array.

These two patches guard the DPB lookups in the drivers and keep writing
the index itself to the hardware as before, the same way cedrus already
skips out-of-range H.264 reference list entries. Only cedrus and rkvdec
consume the HEVC slice parameters (visl only traces them).

The index part was first raised in Pengpeng Hou's "media: cedrus:
validate HEVC slice reference lists" (23 Mar 2026), which rejected the
values in try_ctrl; review moved it to common code and then limited it
to the counts because of the sentinel, so the DPB lookups themselves
were never guarded.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Allwinner or Rockchip hardware. Build-tested with LLVM=1 W=1:
rkvdec on x86_64 (VIDEO_ROCKCHIP_VDEC=m), cedrus on arm64 defconfig
(VIDEO_SUNXI_CEDRUS=m).

---
Orkun Emin Sarı (2):
      media: cedrus: h265: don't index the DPB with a missing reference
      media: rkvdec: hevc: don't index the DPB with a missing reference

 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   | 20 +++++++++---
 2 files changed, 38 insertions(+), 20 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

