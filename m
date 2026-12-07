Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666203;
	b=h+8DuBUYYA8mbPTt1PvmOp7lwI3EMbi708MeFxX/XUxm9g6y3PURnEOyLG2KTcbQSk2k
	 hz+0imUUOUJet0Jz76iPtsXSDWye1/U6SIQbQY2iBRIW37ojtu6JIgpd3EyKb7sOPIeM0
	 MWw6CPVohVnTInFzO3QcAL7+GLUJTIQGDvFY09t+Fz8ut9aNEe4gGjhhaGxkFb97QwLEt
	 Atakv3qkRaKXoDhD4L7o60sMJ8hGNdwK//liUuqn+FTnTHLrdHmYFbsDrBWT1Z+GjZebx
	 a0EefT8OjDwDLeHpXwH/+U7ufWyCT8m/g+IjK1Ql/z9Ena3KfYwyhUxovJB/oVW2rUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
	b=AfFZpBCJcc5x7NWVf58tAbCGcWNJYc0T7fv5RbpdSRmyZjv8BAgD9/iXQSwafLI1v2uh
	 +x8Brx18yfuRWDSqWqc5OvmdeBjTSnogVjFqVe4sUx66QvuxE13BgbYVNsrE7wB8anKXy
	 qm7mAMuJW/fbjZ6VAEkuy8zFSKkbWaqxQ8z7bJBTwPaNqgL/HWXrsflsu3W6Ytida6JXL
	 Zfq2NtipQei65Lm6i9vPa6YQJqemPa9NJOOo1I66fh5Nj93sNSqc/3l+3PLL2/AkkYbQ7
	 QL5dJnzJzerUEATnNsDWwPdZN/3zwXULPsVx1gpJqamWm1qleEWT1eMuIQ4KEogSCPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqF370gx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E777C606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 17:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E777C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqF370gx
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99075306daaso1814557241.3
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 09:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796666202; cv=none;
        d=google.com; s=arc-20260327;
        b=YxwZIVR9cuaevJU4YdG0nK0yp8baHqECR9gDjENvwbCmGQt5rLxweLppUcmxMGaC9W
         Ii1/eYf5hSQ1zF9pPacIJvhmdS0b/JqOyIt8Cc9NN+ixCTiwtMU1iQVM6iEzcX5eZhsg
         bpIVmPnvUYh2YPkaMrgpsWycITx8li/9mvYhuyhKBE/nKqhykMcgj/WwsFXeHjsn/lUk
         ii5cY3PgP5zlIJ7BjD3TtrqVCtRiozHqvLIaSrU3Vnkwe32q/RIiVH0hDeiWC3HeGj+M
         5ecRUFrOWFgiq1eaCX07qMFzFo9aAXiVbIRmVt7PFjdAAa6Wh0KN5in7Uo+3epc+Y3n4
         I6VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        fh=Imn445yXEnWK5UQLnoWtXvtGirwDrKj60aIEIGQwSV8=;
        b=Bt6+zhUYqklgXF+yYB88bCyGx7WCCTcdcwqFEg+n2mR6P9gBWsEboKIlP3VPrIeKdV
         eCPetT3Y74gF5f3aaleFPVCAeM9YT4Ui55ZMwurr5AQqQau/HboZHlnJ/lBoFPZK7AHQ
         0DFMPvbLRV1BwKnW9h82z9Z1V4Hl/tpZNYJ7DDfNLGXEIj2emkAvszBi96oQirZpOCAk
         JhvVnbi6MSpS7QlccFVXoZ42vCGvpwRkKgX6iogXCyXwXLegtbFhgDGJatzjWkVjg4jg
         gZLZ8PmNqSUweL717CKcJTMaVBF1A43ljlfqv/vQ6QZSlIYyCsP1Qg637U/nJnN6j+9S
         2K7Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666202; x=1797271002; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        b=cqF370gxfpB0VblDwfMdzzNLS/nBVsaT7yuvNORa21CI0bwfMikOnGBX5/3jFyl3kh
         EUjamL0K0R5XNEuHZJrcopWRRNubVjt5/G21Tatdb1K3YFa5ilOI5RyxA2nTvFh4kWl9
         pXoZ7ZyuBuu+M9UbPhHdDVHqWFj6MIN2PaTRrkpg0ekOIfM6qAskYD7mqIeRSjA2UyAU
         5yUL4pNdqdQDwf9E6Pak6dsMi99VAfjY2cNqgAufjYm9AhDHWi1D0nDRvkM1LWWsaKo8
         PNaFJlbzLjPaBAEHg4d8wYT1R1GRo4onlhxA+vQZ6Vb45lHYRGMAIs7XOndEXX+54lug
         MsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666202; x=1797271002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        b=XEnpEdd8Yu+hC5Qziy2v3oajAWsD24zNrJe5121aKVawnfyBK/hPgXTCBHqTSxrYZ/
         Eh77ep9lChejzluMhwYVuatNjAP5gmyUW4Qor8Jk1LPPgvkH+S8i4bpIbLosj7uYgUx/
         FmgKpdlHob1DXSdP59LnLHdSqdjR0eHnEtm5+OwSg9gcYE+0YCXQuZk+xs1FDieArZx7
         jfQQmqd6vI6W+VcLNGQCBrER/oYsrxng0RBuR1Dd3kPflPbHNqH3AgnK/OCfqiz0sKfT
         3wR57s6lUS9q48atUnLbDrzeh2IUSLhjUifQ8xFXIa6ooe3OW5BceYvsw7Gi0Aosx99d
         R//g==
X-Forwarded-Encrypted: i=1; AL+hErHciq0k36+yciBiHgfX4dHRKC+kg3dzsl8HonYjmCwQXAPxUYEWFl6AatVlkt8ZYAtLgqpV2mLhWAltNw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvNFcPn6r6n30UQmK7StC8SYh/TpXeKey8v9SVMBzozzBr8Bem
	3J50LKpByMoaUFR/b5mEa9dxJ1DwhyKmEeshGEqIEaErAPxiuEauqK44R5zXL/sExf8t9U5+B+R
	fcXBC7JeY8B2zFQ9fIeGDlZfb3DxzjE8=
X-Gm-Gg: AZFdTZfUVY0t21AyNJGm6uOVbHZaut5xWylNFtWMJL7v4bAn9byPq+wF6rc6Cowpxph
	jawf/VPD7hEeZcC9kOns8n/AX2ErCD/6sahTmNwCiWU3mzMPSBr/i42MFBqPrNG0U6aBY3RxbdV
	8BKjzYXE6A9xMCdNR2r3otnMSc5q8WTzpNaRYhtnKKcRI9jvoKLV02NOxpvftXEzFbYiXMfgQv9
	UJCRYWb8QXOhPbQh3M3XEJ3IeEEUaFh2cpoD1fSObigz0eAwpFLmt0NXynrEmYisELp2JM1zdqi
	soz/W/841KoK3yO9omdHku3jfkxXn2yTk21HxfWFOTMdVh37NFHkRWr6p76fQ2ongWyC2nFaWeB
	Q41ul3DJPV2D7hgYgtSvzcqYdb55KggFIOedgcZU5pmAINJlVZWvFePhZJgA7v8+USoc+Stbohc
	6zlA3a/NyHmxX80qWKFZUy26nIk9QIENjOw856ktRzseNX4CVE2l8K8Epi93GjoCKss00CXUrLA
	s2aI1BWmZc9BeEsV4uhDjqHIpyuv6g=
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id
 ada2fe7eead31-7db1890c0c6mr4337750137.9.1796666201788; Mon, 07 Dec 2026
 09:56:41 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
 <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
In-Reply-To: <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 10:56:29 -0700
X-Gm-Features: Aa3M54rCesr4rHWaU9f8aqQCgV0Tw3T-qDgoJ_kxBNPTq6jUaVGqv5x7HhPRk0k
Message-ID: <CADvTj4rrRTpAN1-G=RcgTp+VbMKAg4A=ZVvpv7vHY5iJgJLU9g@mail.gmail.com>
Subject: Re: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: =?UTF-8?B?0JLRltC60YLQvtGA?= <vaksick@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:34=E2=80=AFAM =D0=92=D1=96=D0=BA=D1=82=D0=BE=D1=80=
 <vaksick@gmail.com> wrote:
>
> Hi James,
>
> Tested v2 on two Orange Pi Zero 2W boards (H618 + AC300) on top of
> net-next 76c4fde24 (7.4.0-rc5), link partner ASIX AX88179 at
> 100 Mbit/s, 3000 pings of 1400 bytes every 10 ms.
>
> Mainline has no H616 PWM driver or EMAC1 DT yet, so for the test I
> added, in a separate local commit, the vendor pwm-sunxi-enhance driver
> (PWM5 in bypass mode providing the 24 MHz AC300 clock), a board DT with
> EMAC1 (RMII), the AC300 package node and the SID cell. Your patch is
> applied unchanged.

FYI I have a series adding mainline H616 PWM support here if you'd
like to test that out as well:
https://lore.kernel.org/all/20261104-h616-pwm-v8-v12-0-8ed39b0dba69@gmail.c=
om/T/

>
> Board with SID 0x2c =3D 0x0505 (code 5):
>   - your patch programs 0x06 =3D 0x5800 (+5); link up, 0 % loss,
>     0 link flaps, 0 RX errors
>   - writing the old value 0x8800 (-8) at runtime: 10 link flaps in
>     20 s; back to 0x5800: 0 flaps in 20 s
>
> Board with SID 0x2c =3D 0x0503 (code 3):
>   - 0x06 =3D 0x3800 (+3); link up, 0 % loss, 0 flaps, 0 RX errors
>
> No "TX trim" warning on either board.
>
> Tested-by: Viktor Lazarev <vaksick@gmail.com>
>
> Thanks,
> Viktor Lazarev <vaksick@gmail.com>
