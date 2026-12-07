Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639689;
	b=pA/fMdm6VPJJeKvcDbMhO2RxRQjagQNVMFwlly/8yq0NiOUetA8gNJTg6wizntEz0Ecl
	 FADyA7WkVZMnXijgby0FkR48kV2U4m/TTxwG+/3KrZajtOqA8K+8q2d+hQJkReta93W5y
	 m11OaCjMY65g9dmts8spNQpAYXeck4D9cRIm5Qp8cTTiOpRSNGNxQ/K3FAG9rNk344i45
	 6G+cEivkKs+KPmN9fakLIt2WhCOPdlBAvLyklFetiW98ixLU8FeQtN3pKNfH9ESmypEML
	 Tk8hBXB5JZXcR7VhmYlrWbX6JbS06MrLSMfLomvthVy+cFEt5/Vo/id07yyGUyAy23w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
	b=PVYqZYJkQyOfi1yfpc4ul3g0i6xIlnl+LDMNPrUWgtheNFEH2S13lUrymoPzjaks82Ed
	 zZgglY+3LaagxmVmkdtZcuGk4bk9uSqLudNzXJ2EDEiqy3AG13Yw5YvI9vyxEOSIxJNJ6
	 gRdkE5iyNYOhZ5ow3fzUBf98oRoz5kpexD8Nqxzr0FkqPRsMuwQzDHdyaXJbWe8/16jdW
	 EZtx2NQF8DGs5vLRiUKnD4hwt7HZJV5n/gaz/NQ5TrE5oPxOOZunqHMKhiV7DE1JrEw5Y
	 lPzosUPJsI2nm4RVu+K3h6SkrYKtUbhaoA3898Ui67KW5m4Z49YsYqzKcF5eDpE1peg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsSUvFJg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4954606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 10:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4954606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsSUvFJg
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4524099a12.1
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 02:34:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639687; cv=none;
        d=google.com; s=arc-20260327;
        b=GMe7dTJHVi8DjOsiSOXVPQHI1rVKTU0zV5tQNsduojzzRcaIH0pBTiyjBbIUM6m4cL
         1G0XJDlajWA6uAMuovRQq0Nt2RtLbeo2lARyXb5tud8VPj3mD1B9I2gcJrE01Xd2W+aS
         safVzpiYZ4arzH0kSSu4zDLOq0OZo1I+Es6Jv/+Wz9/HDhWCvgVa3ItIxeBj099cngGU
         6aGkbrYSfOYLT/dW0Ekt22t5aOEMXA+zeEx+YBpveeTFEkPMrUKFXA1E4Wir0vPoOp8K
         G1fIC1UHRC3BF5o6PjCwsi6QZ8sNSTzcvTjZyGpM72Bpf2vYSioANFBbv6wL9fa5iZ5p
         ua2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        fh=PBy7ONnyaPZJJWYOW618+GJfD6TygY5v+5VsSHUmMFU=;
        b=HYTFN6XzSDHvCkE312QZNxcHQqCTpaci4IEoytIVBS2y/kwIRBfmKcg66/mRQCo7zj
         DtKapWx/JSmbUZK33OSxpijuLkQtLzGrYmUg6WQFH1P+E3dBZw3or6i/qVmkKNnnSh5z
         jbiMHGWbN5xb+qzUzihWEjFI8673QtfZx1CjuCMqzB2qdXsaZRnLg88nzL3X3BHHNY1U
         Kz6/b6/CvVcRwjWkGFUxS36exgc+5rgQkwghzlzZXFklwptnmWqLvBpB6wd8CagKa6JX
         aMl73YlPU39BwcIYW7IoABFL90GPgKo+Xkv/eYB3feWQHnr8neQm3kM5bv1ZEHm79DPA
         RRTg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639687; x=1797244487; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        b=qsSUvFJgkpCzeB5YjzxwsiQQQVs+PB5IJ0dllhgwMVBejV7/e2ms+HGUjRyk5AX447
         PIy1M0nS+XmSS2NKJ3119ggDEQvuv82YadtT8z4wOVpE8B6B2Dva46cWhjE/teizCqv8
         pjKP55KqI9t3jjvvS9ISD0KcJKGozQrInfSDB27eL90ifUbmgtbKgxKRjo/9p42PE4YE
         pKBaKkqrrcWBqQIQR/mQP79Vx5dmfZViiZLbfiqC04NvKDqyVpbnXgYAcOfZUkTtDg9B
         z2gkmppHtGjjhv34hqR1RxwTLIV5b+08rDyCOLk2Jikd69Ie6h/PDEQMcxYJfx7Uwppl
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639687; x=1797244487;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        b=GI/wNlG5t39K871xipvaekcs7aPrr6+0jk4GD+yQ1BtesE7XApjCjHqpPX+faUeGuS
         ubTwOz1EKwWHkeIZfWME9gja9E8wI/E2wtET1gQImjclJyW8poiWwrYegWeBe66YiD7m
         r6Uiypf340Q0WgpH4rvTVR9CTFtiOQi1fQAlvrNVyM7+asoZmjXJTLNMlZkxj1qrrqNJ
         IBGnlvBtHttNm3156tFbljkKY83H6UMcaf28cMam6P8AAMgNxrgUFqsTtDeEmVE2q9Ao
         LXKwQrDgAyW61kEOSevR2pr3zL2dmtmkzRz2RyY56oTqUuq3575MK00ui7PUZAINK1Ih
         k6kw==
X-Forwarded-Encrypted: i=1; AL+hErHNEBjoo/quZ1hWiU2ZRKJtC/LPzL83rS20HgwHid8PEyIL+UbyLMkue2TSEE3233eCJ4hoC3bFL/1TqQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnQeTikXhkt1HtyhrunaZValKInBq+1mgcmiZZ89H26lPNQQzp
	msfQtH/kr91KyL7HzwVHGLPX6ULEJAXKecmJ8KbaqGGCAIHQgjWG0daEZLMgXJnmsqchi+ZnWEu
	Pn1WGpK2qT9sKE5hxJXkuXnc9Ax+rYog=
X-Gm-Gg: AZFdTZd+JHUYDTkNe1U4ElwmV0JKaCoknt70sqjo0DkxU8OxkIiPM1CKxtaXid5wDkr
	kIzRSgr5x8jpEOw/8ZMMZ2dTMzJv7KQV16Nt669vvQENXQKD4qeDiRXmHSdJjg9Dn+FFYCgxnT6
	h/egne/tYF0w5lMf49/Zi0jeBDZGSO0IhOqTVnJwh5ruBgQzb23WXBVixSOTn10ysA3IBQvWZ0r
	IXN5ymnneO+1jYz21ZfNhoo+lVOHjyU7vrmILJynLcS0jVQEIZx5dn9Ahu9D1+hugoRToOYZaHB
	VQWfw4BXa2W7uXYSnobfdd6ZaRgcmJ5rHgwqgQ+0NDR4GEpoMXyqmxc7t3hknrEoiahJQNo85Jf
	2O0sLIGb+Vw/KQfxOqwIxfNsDh8NraR3hsDSKRbc7h8mcMgOzHs0X8/tr
X-Received: by 2002:a05:6402:11:b0:6ba:13ce:6165 with SMTP id
 4fb4d7f45d1cf-6bc9c6b58f8mr5478757a12.15.1796639687186; Mon, 07 Dec 2026
 02:34:47 -0800 (PST)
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
In-Reply-To: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
From: =?UTF-8?B?0JLRltC60YLQvtGA?= <vaksick@gmail.com>
Date: Mon, 7 Dec 2026 12:34:35 +0200
X-Gm-Features: Aa3M54o8YQEqY6S0yh8pQM6i8ihthT3rCYutkiua12PQYgkozhuUH0GV_uqMJAU
Message-ID: <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
Subject: Re: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi James,

Tested v2 on two Orange Pi Zero 2W boards (H618 + AC300) on top of
net-next 76c4fde24 (7.4.0-rc5), link partner ASIX AX88179 at
100 Mbit/s, 3000 pings of 1400 bytes every 10 ms.

Mainline has no H616 PWM driver or EMAC1 DT yet, so for the test I
added, in a separate local commit, the vendor pwm-sunxi-enhance driver
(PWM5 in bypass mode providing the 24 MHz AC300 clock), a board DT with
EMAC1 (RMII), the AC300 package node and the SID cell. Your patch is
applied unchanged.

Board with SID 0x2c = 0x0505 (code 5):
  - your patch programs 0x06 = 0x5800 (+5); link up, 0 % loss,
    0 link flaps, 0 RX errors
  - writing the old value 0x8800 (-8) at runtime: 10 link flaps in
    20 s; back to 0x5800: 0 flaps in 20 s

Board with SID 0x2c = 0x0503 (code 3):
  - 0x06 = 0x3800 (+3); link up, 0 % loss, 0 flaps, 0 RX errors

No "TX trim" warning on either board.

Tested-by: Viktor Lazarev <vaksick@gmail.com>

Thanks,
Viktor Lazarev <vaksick@gmail.com>
