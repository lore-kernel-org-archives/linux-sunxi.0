Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344838;
	b=CdoG4GTnJ0yziKzTS3WWnfwjKbXb7MtFWU6ryc5Px592ZeJAHJbq+TXDod5Y/HCJZSHu
	 vrWteHgoksVitcuqieGUDtYIyNjSMKIsy9DrvB6gGNsughmbsyyLbaajckoQOLJ13Q/RT
	 lk0MaCp8SmU6V1+sIU2gdVl80Hbtd8JTrOzZGLHLrGFxXp84POJ6txUHzglPN5FORzXkG
	 TuYTM3ig+pr5HkygYE2e+3L3mkk8xSz7yNEs2BDSqvXY2vItSLTiw0TrtP9vkVN9ikGou
	 Z0R+gfNeWqGx29dPf1YeKDGmcZvEK6T+PQaeTg+pNO4Tkx6l29iqftAtEmig4b7RutA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
	b=h4M37Qr8rtnnaP1th/ALFcSNzFMhqcouJKOyqy50+IUtZSQIMGNtpzrSkNV+DhF6TXy6
	 G899aO1Noz7NCftPDLKa8wkbyu9C8abhbBeTPFYPcva3OfzRpYOK2nRG2MCGE1TPJogQz
	 +ZBPCdvEGbER9gzXBqBX6COcQ8Kf8ts/Knk7MWkpbvZR7a8lTWTk2RjmFTfhxapRkTbzv
	 9g7Kay/VjxrmkCCT2RXbWM4jugTfIQCs5yxIlGwIxLGAz0Wem0D3fYGQA35rsCfihjRva
	 um6NhGWv+HE6m+FkpvZshaX87OYqXfGyYg2tMOpwQaGV9qobCbDPuvPvRAeVCa6XeNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVlMImCR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32034606A324
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32034606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVlMImCR
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b724a664ebso8550627b3.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 06:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344837; cv=none;
        d=google.com; s=arc-20260327;
        b=CV+KezjTawGFpRo9Q3Ai4Klyjn+WAArTI/NrP/DwTdgPg34Ipi2YcSm+hlh4Iijcgj
         avW9y6VzQVW4zBSk9DyD5Q1uhaURF7ycoSbnCTKxebaNt8F72KmVNK1L50oUu4CpowtF
         5ppa6PkfoyVnXhnR9LeUkKf9pDPLFXL13B9sT0zn0gH6qryBKlcdwfBc6ADXGjmFw+fA
         fcVnPgVYFMQIHEmk6eY06qpLWpbsnnAPqdiJEB+Ln1SyVaNdSG1ypzHhEWMCrJEDYpbL
         HzG2tS0h4N8KtccoF2dapMw/3Izm9fEipotDNRgPkrxhDUlwU/uo1dUuf8wpFTUCA2J+
         7QfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        fh=QfZYtTcx1Ick5X1fP8udMzS0Rt+r2yTv777A3n1q3d0=;
        b=FPBF1QP1LSiXW7x4XR4k+ckG9bz2dlU86Uy8hc3fj2f6U+WSFGu8bXCD/q4AH8dG+q
         Zyu78uhnbJc5ly6dJ5LkZ9go9wNdjOlUFKeUEt+0NanoFttO4swEsBaH9/vP4PgiCDNS
         T1zV9OBLSHzz+9I+Pz8RFFOwkaBDUq4CacT4516F0FgLvcQgzu0r7JYqc7JRfu7EF7mh
         TOl6sMtB012XSd6WrctOyEXP0lflA9S4Ee9OTrCnI4eTkVfPw0I/sng/Hb9+UCA+M3NS
         RQ4Qd3/byzc3mEedvt4YWVm6tuubiRRz7rJGRwJa687P+rBZcp+he0Ooaqf4jMDaCkUq
         eeVw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344837; x=1797949637; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=IVlMImCRK6H8p2SOCY7eZxvWDfWMQigT3CrpZLpiodpbh7O1t814dpKyULmTdZ9Hcp
         +SP/+Adq/YbJ2B4TJOIXvtT7s9iEbVcAu9ERA8RzbE2nYHUrkwp5lvqfsIV+pKe/08AQ
         eGbKvgk+e27x1knspe4ILapJR1fbvShAb5F+rlrKkbZZyiQbrXevR3pWE9RLRT6JxxsU
         ETtWFyDXotiGaQCh2ptduR9ilowHdWLJ6vm7hztLiv2b4ejPX1Df4OcTL/YY1cD16QBD
         MwoNhHWrWaCQwDYerc6I8v+q+ArMEYjEAg4EkO4mzzwn8pILNKdx5dP7DbVegajMRmHa
         B+CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344837; x=1797949637;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=rI+Bdy5i9B7gI1FCTGQqnwwMNcic4MiPa5G4H3QYcjadID8/iwWbCpJpqQ7BnAq3Jm
         7rOXitltkwzk/a3jaxnpgxjKAnDR/W7cxAMCRBMO/9tRXj+uicwUSPKCw2JZH0AlgXZV
         cnYHbaTLulZEhulFnGDnvArPqSFuBqobGfeYhGCwmCuOVxmT/5B+ofqTV3+cz9u8E7Z9
         vjexRXuWpEibKq0eW7RkEpRI2RC4qHa6gKI1/tjEcDRhlh+7QKWT8KAp6K6LBTCxHUOv
         ordNqOIwt9Obq1/DZCccQUxFAPyM01dfbXylfOFdLNFXAhpB/DfseqAfJxV/d6XE7Oac
         wSyw==
X-Forwarded-Encrypted: i=1; AL+hErFlML/XhMm3VP1eNZD8TXZIKTNp5nQ9f7Egr78dW7fU13szJbW0RTQV6WuL0/GTFIgIyvWmrjaexNbzZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGIXvzdaty8xcCptDDrq2/IyRsnCYQRrYcv4aef29EgLqMAmvv
	GqxDx1MLE5OK9GYhN+oUJmZAK5MWdGViZCad2ZMve0vaVLWsQTwc/JsNhvkjvyBBLWqj1OT7reW
	JnZO+u3iwdUxxGgVkrJ8v225Dpt0nWg==
X-Gm-Gg: AZFdTZflZmvX3mWe/P389iD3PD7rbg2PNow6ZF/oBzX+CdBpKY2CVgoWjtpnHXrCDkF
	1Kz1vH6tcKnsAidoRWUqt9LtDaUKUbQSpNhhvLISZcQkRw1bYeS4sUYmXPcfvVoSaIfzHpiP2x3
	x/5+3Qif4N+gV1X2J8P/CGRshoP9luUnjWiV8nA5v17RxDW20miyiCIBthT8oVnIQyGW6feOZh2
	AlLfu5OhtzrIFGg3FubCOeYZOpGQm0jsrS/ih2tCEqCYcCc7mt3Zttj/nvHmFZ4lWTgCnoBBqSw
	MEbTiONj16BHsi/uQlbKLisjesnoftGR07U4IOun7cswD+EfAs7hs4MTfqyNXF/1CrRaUtBmjE9
	mIIptxYJmP3M8CAt0ELA//wA1tDONw7llQqRSr2NuRBz5zuVnVwjgWAh/sYfvPhfIkEEsrmqoxq
	63zlJ0vMiguSp4ehDPjVip2XWF6bQwxGqaklX2
X-Received: by 2002:a05:690e:4147:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-68093bf56b4mr818810d50.40.1797344837148; Tue, 15 Dec 2026
 06:27:17 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
In-Reply-To: <sashiko-outbox-270100@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:27:05 -0600
X-Gm-Features: Aa3M54qZTCVDnJvahOvvx_VRGhQgizU3bq4YFQ4txmdwAD8ZhfCCIMA0RGkvKeQ
Message-ID: <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add support
> for the Allwinner sunxi musb controller") instead?

The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
(v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
reference, so unbinding the glue did not hit this use-after-free.
498dbd9aea20 removed that, and a bisect lands on it.

You are right that the probe error path is older: it has had the wrong
order since 744543c599c4. If there is a v4, I will add a second Fixes
tag for it. The maintained stable trees have both commits, so they get
the patch either way.

> Can the usb_phy field now be removed from struct sunxi_glue?

Yes, it is only used in probe now. I kept it so this stable fix stays
small, like the mediatek fix 9e849380e3f8, which also kept its field.
It can be removed in a later cleanup.

Thanks,
Rajan Y.
