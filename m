Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344978;
	b=5od+WfRW3GyqiWJAfFXRTzqfVcJpOlBDDU3qqKXs7KxBJjPIQxtzUtO9MvAdPRTadcmN
	 BS8Ni6f0Cg7kj3tnjquw0eyeJ7yFsgCf2KldQ6s6JAKOv7EqSyB5ug/bZ3QKI/knN/NIx
	 NPuAh0KKlmyM0hCr2/XACHcmzgQJfKSUflJGx2sR8xPmFE1dUlKVw93Q6Odobn9w9/9h5
	 wdyE8m2DrtEcMCoq28VgbSKf8zaW3PGEZ5EWhOBzvjZiU87Ja0rcwx3uL3r+1Ni9YJFyb
	 PNSn9vRttZ5fB9JIgbtV1W0XKur00Pd5Ct959RVJTtrTBzBbc9f3RR63MIk2278mxBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
	b=w4tfQep1PlU7yVcd1VrOErWQf91uJRGdxl1oKkiRFL4eJuYTzQ5VUBDfSRcwCTMYz4Q5
	 KGCl9i2M3LHZsH9QI6G6W1WY5v5jFc3/iGJmJ8d0coLWt7JM8FcZsYZsICbmsRMKAqn98
	 /YcYj2kpEunbcGu1HiqtZMSOT7z5v9A4QebCr1Bvxzb4lrsnHvizJDczTZFBzdTEpCX+/
	 /+lm5iBtH3RHWvrUYhWV/tQBFzJRx5Tqs8ULz5fQZxK9Y04tgoH/BtgRz2qik6sXmBGOg
	 9JVtDH7uaxgPsWAwL1X+VZPkatY3VYCsI6pB8Uq2QA+N+1rbNWppBZj5R5NtBOJX4xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzEzgm6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489D2606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzEzgm6O
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db763cec7so720034d50.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 06:29:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344977; cv=none;
        d=google.com; s=arc-20260327;
        b=jhmHKpfOm5+loKR7B4W9aB30Gx4pa4NcxLDsYHqP0SZKTNiqXIxpNkisaK9mTDX4EN
         zzdRSnDCChfWR+VY8wiHFOAHsaimgEKo9/IeIBfkDmoTQP1m2q5vAoqdFe9RtkZigeWl
         FgqwrzGbM/oD66rGonPwGBaeHaWN3i1w+RawMrXis0TDAHg+4G1YshXwrC8i1Mfs2LEG
         Mp90FkWCf9OgbbPPXlBFJzRE6bgZpJAMA6F4f+oQtjEMRZ/8WxDFEf2bcuGHmUEZASbU
         4AndhpNA6uvKBWI6AdI2GjsbGL0rSYp7S30PEDhpO+vqO8/x82XHI7ItWTVxhgmsmaMn
         dBQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        fh=WbdXtvXEH3ENhr54IpZRIKr0DT9Ji/tpqKbVMlJiQpY=;
        b=OvuJbh49s6/X1g5UHXpwIaeBI9mc+gVGUpED5D1KFdi9+TBcp1MJHmY26ysArU6b/R
         ck7Jp9d5gOzp3mY+Esjppu4To7JRjVO3Q/X7MG9Rfj1t9bK8k7QJ/2UX/EQSIA4R0bsv
         m77GeCUT89GVdZSKbeKoBV3e5gk2OrXvfEswLmD2NjyzCDPdWNp25H3YnDv4OCRNF8gh
         z48Z1uwHf83+2baAui1zw+tX/TuhMzv/v3AuB+LimeCPrWWx3b5/O6b0TzXecUBumidO
         brCQY1k7Dct3nmgUPIIn4cdHuwfv/F10Q3mRTSgvJ2Q40cLaFMzRGjWb5WvEnnVPBlNL
         wWxg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344977; x=1797949777; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=KzEzgm6OpFr14N4dSvmrTCyPsuoCDWDOwoTNL3N9NKJQk5uL4KFMqwwBNRLXSJQ8BI
         2MkLYyiMw+RpQtH9rSfFYQXZYxTPAMeSnJA+gQPB65xYjsmRDXB/7aCSsWDKtRNGsPPg
         4IYtphUWpJusK+EACOrEEy0WLSWJkflLJaKkqOjQufFMXxl6BBcsEwdvCMsaYUZlnigH
         s6azX02pdv5pZ55bk5CmGbC31gEhRRbr+hp6gBs6NTvoZLC9TCBlR/ylYJnW+vVz3jG0
         E9jMwTLai2t98PxSUDjFs1eC3ysv6QrdsuI9NNfqo6uHeBOlk5t//QlXHksOwN1Qi5km
         sS2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344977; x=1797949777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=BccHoY8QSKbL75fPBf+63J0A4l85oUjOxfaKeuwf7k2mIWHrY/wyxll3F1xxcoMUa3
         hyG8SnDyVw7jxk50wiL4Xyz8KPVOT35uIMqvuWIf6SR4YOh/9LO+cMEVY/v2LufS6Ven
         irk688YVs6R0U5MyGtalQSVMOr/M5DfuyB7aA22RAhkNX6mkMMqdafPzOykiTG0Nm3HS
         x5EzhyqFZezJOglPSny7xtKAvx5bIZGocJugoIndjSRRd438PdyRVS9g1KmsY12Sd04X
         RqnJvKGkA+BEQmYBolFRy2w3kDTU6AoYvmWM1TD3AKtecqVquzYoawWCXUzYBj0fOvRj
         DKDQ==
X-Forwarded-Encrypted: i=1; AL+hErHP4gN3blzQkn0MBbqoTNMtJfyFVMa6bHTTzLv8xoxgYuXMJIx91OuydRLOTxXClzSfKLQJYajgSkbXTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHdaUz3rtyotmOFzBjwhms+j+BFxXUd8qPj6fXuWgfwxPzZj909
	gIwJtAv5+k+w4vbEf9VuC2jwOCe+GgNv5JYRKeMef4QI0GjArNm+8tJoSuhz0Rm0fdCTgxopEVP
	hVOHY6gM16YKwQJiAqlymGzM/zxeyOg==
X-Gm-Gg: AZFdTZeU3wwWyo9v36FJ3+awD2XekDRP/it99dXjgkORquFIjI0/FMetIHHR618YwLY
	rZioQBtpZAQLxfeBtJ9bwplgpYPmiF/cwi5Ol15Y4FpgHu6oo/zQKQibqVR6jyjeSmIQPrmNw6q
	Lcty0PbCX4dQCiX164CwWAa8HvotHj15rhfTZanTU7DqhCYZ1duZYJScUK3a6dMGdBNb3/G60se
	YCN3CEbprbsWI227bjt6yQpHLZ8ejCrP/taJCWmNKTC27vaPIj32zbufAYKwboxVRBIPpW0PVGS
	opkvNNNjYZPwDFSWsKS1EBVnVdr+RAFHzSegITlYuY1N3xAlsLt1gFXbfQQR9R7uqHlqe+xnR7r
	gnY0zg0u9kDBkxokDqLcQHv3S9uZCM2JUi+im92s3JvI3JwEacNNllFPBalndSO8uq2x8IQYL4y
	5KMDe9qTSv7a/cfaS3nmpp5I3+3g03VMhwmzo1
X-Received: by 2002:a05:690e:c45:b0:67d:e4c3:d835 with SMTP id
 956f58d0204a3-68093bf7b30mr833417d50.38.1797344977273; Tue, 15 Dec 2026
 06:29:37 -0800 (PST)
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
 <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com> <sashiko-outbox-270112@kernel.org>
In-Reply-To: <sashiko-outbox-270112@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:29:25 -0600
X-Gm-Features: Aa3M54qdHl1RliTo4Tkw9hXB3kgjinU3HJc-FP190HBroiXW1RBzIIjVBRjC6Xs
Message-ID: <CANxy8ySJ6QMkxQcMx3pwYKRwj79m-XfDRzOmAuRywMmjomqEXA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] usb: musb: sunxi: Clear the PHY_ON flag in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can leaving SUNXI_MUSB_FL_VBUS_ON set in glue->flags cause a spurious
> phy_power_on() on rebind?

Yes, if the port left host mode while the child was unbound:
VBUS_ON is not cleared when the child unbinds. It has the same cause
as your review of patch 3, so please see my reply there.

This patch fixes the stale PHY_ON flag, which drove the PHY power count
to -1, so host mode never powered the PHY on again. With it, the glue's
PHY reference stays balanced.

Thanks,
Rajan Y.
