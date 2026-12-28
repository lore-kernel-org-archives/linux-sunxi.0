Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492675;
	b=0Z/3w9+lOkcs3z5drS0iRPj6J2kVOxU79urvru6+LwyUiITHaceiNw6vMIF/csZnZlaV
	 ypYgY2jE0EHu3Rv3f9aD77msZrICvaDxMfM334r7wsbVTxFxqhuokDSkL6/y/jZhimkK6
	 livqPQB4+OccePJcB/MkfthNpMMq7F9dHEw2ywkENN7pTWW5h6sCBnLnkdxhxOZ7VHuK4
	 yR6pf3oEbS9i4mzWN+8psX7U/Qo+1QHgpSBd4GV7+pAyZv67R2uYVdB2zWS7jsIHYBCp+
	 OXufBYa3lU/vXVXg1RmmsgykW8MbFVeAQttChLtNV7eJNOaR1IDEtgSNRK0p6lfTW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
	b=u8KuZxAJ5Fl9ElLJIC6E/QNLH3v/1GP1j1NfEbSDZuex4XH7AEupDJTT7AgaM+89Xb/H
	 NeBIsgW1S4KegbhHyJtpn7IC/4Y8p3D9If/sV/pVkCKRArlLUlEcczKl6GnOCVL5GiB/B
	 LCJ0Q4kNDijAK5nYf3sMkt/2hRvPgr3niZcPlhK3zFtkzbU/8MBLVXldOn2IrqMba/RmU
	 3jYiQFT3XsYGndnRfb8UJa/jnciA8LNQaNc+R7zLSmV8UjU+DnInuZU5FqhtEUMjEucgt
	 UOxXdbiZSYBCO/Ka5ArEIo92Y4ZNgYJ2zpPINYLymnq962oUNqlIjrCmaOoTO62Dyng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtoJ9jUu;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3480606A682
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3480606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtoJ9jUu
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4eff7a00617so392171f8f.1
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492673; x=1799097473; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=DtoJ9jUueRL2OSY7OD0xSqjo6pLJulxsnu98rKdWqodsk6DbLjkjLI6+yeuLTco5T3
         AdF1Z9RVeDWjURYuK3fEake5ak30G10CQBo4WTXTrT2Qm2bdl6lUStXt3bNKETxA42MX
         4c950vOEX0Hc4OaXwCibN0I8YAPn6i82Sbk8Hwy0S5Wdh5CQs84f54WXcvN3bOzQMPIu
         R/7DM72MX9clQR5xFEVqsOJPIq467jSFwigEx5TEqlnlh795qHXhsel+DyInWpeoLDkK
         uIna6rvs4Sued/BQsAeEb7wMIvbtmwgL+IsTNlGt7X3JJ7jTizYZwFMhEPYrT39l9VWa
         9u9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492673; x=1799097473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=wmvlkrhgGW0XKS1/TlEhi0Wky6NzKNpb71qOuP61I5uEG0kZU2InThEKHV1+SmFk8T
         jsJPuzgDlhkTLjGQwIKdikzHWDPNyDoQbwcP12mqoU/SRLj3ltOc+DaezU/aIZhy2W0b
         88/hEjBbhL7/+qEPxxiuqOmCgF3GgECmwLZbVQukDd1uO9HSMwK8o2XJv4XNW4sJg976
         HhDKBy/YMS2SnvhRTY5HsHWDd3dScoKDOt9YEjfnpEhGDk7Nys0WBvZkCk8rG3e7Qcnm
         +9FYPMcogw9rJHFMlU4SmXDqE7RAbP/Z8TG4TT+UcYXOcQG3/f1F5pyBDTeNMx6ooHcs
         4Llg==
X-Forwarded-Encrypted: i=1; AL+hErEEJsJiLLjKFx8xoljxklKLhdKIfBtvPU3GnOj2FpzQORHFTS50bWgkn+zoDEORLlVXAA/r1szyxnErLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVEAz5ZtdqP87GLcgXvKZfU4WkusG2jj9ooVFJ9Pw8uAzhEYIR
	c5SKprGOeBeey0V12LqXXlgGt8GE7Uezo8Yn+FXZp9IRPWND5JtnTpyz
X-Gm-Gg: AZFdTZfSaAN72nEQpp6Db4iP0XV2ZQtOlZUqRrVzitwGjyNULLC5h8Qj3gUlKr8Ivmc
	+8uKNWv7DmH6HUxkK87LbZyMxkOJA6ehJsSC10lBw/KnC/FH1FGIUvkiUy24dQEJ9opFzNHQ46i
	cYdE2E8BlkLFcrNqSBnLyG71sV1EkBMUNXDoyGtUHUxFeYlk8pS/35fxcvl0QBtXrd3NxcP3RYo
	gYglv2dC3o2avTdAuingD633xzatAbYTpP/4xx50n+kgRYVhjH9rCh8QPo8EFXq7pRam14HYE/I
	WrQOeEjTz6IyjYtlbFrbD1DfhKqsL+ReXvQ4tW3dLzFyOFWZ674+8q4AqdpRRvqtoTXv4n79Q7c
	SquztlvBDz95IoAykvWrFsHCoVOJPzpL0WNXwfJZdUJ3KC7ATgIqB2rCDpc21nKCmTOYmNBW5cu
	Gh+FkGc9xOry/36TnycuuBRSD6ZsaeHFk5tX4tRdJbB+To5kgMJe0kkbsvL8XB36XRczoS8RUW6
	47IOHRP6wM8ToVjGLkd0bKPuqLqnjCxYIDyvAx/ilpye5ciuCYMRXXTDzGswo3zd5fgOblx7K9Z
	8NMPKIb+AWzn2VS5q2WhRBy7tUgpMMhRI+RQGgqYc5xxjgfhED8Y810KISKcfmGiEf4P/e4EHEq
	7EcczXrvyWhySuwhHvHCwEluhzc5pkl93
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr343682755e9.4.1798492673050;
        Mon, 28 Dec 2026 13:17:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm354198345e9.4.2026.12.28.13.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:52 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: jbrunet@baylibre.com,
	alastair@d-silva.org,
	andrew@lunn.ch
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	andre.przywara@arm.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 5/5] net: stmmac: sun55i: Add support for Allwinner A733 GMAC210
Date: Mon, 28 Dec 2026 23:17:50 +0200
Message-ID: <20261228211750.467466-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126064345.2569445-1-alastair@d-silva.org>
References: <20261126064345.2569445-1-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

I tried v3 on an Orange Pi 4 Pro too, and I get a different result for the
clock. Here SYSCON_ETCS_INT_GMII is fine at 1 Gbps.

Unmodified v3 with the A733 properties (tx-internal-delay-ps = 2160,
rx-internal-delay-ps = 1800, the vendor's 12 and 10 steps):

  TCP to the board     946 Mbit/s
  TCP from the board   938 Mbit/s
  ping -f -s 1400      20000 sent, 0 lost

It's the same with the YT8531's CLKOUT turned off, so nothing comes in on that
pin, and also after five down/ups and one s2idle.

Alastair, I also tried your setup, with ERXIE set, no MAC delays, no RX delay in
the PHY and 1950 ps TX delay in the PHY, but on the internal clock. That gives
945 / 940 Mbit/s and 0 lost of 20000 as well. So I don't think
allwinner,rgmii-clk-ext is needed for this board. What did the stall look like
for you, and what delays did you have then?

The stall I do know from this board is the other way round. The PHY driver turns
CLKOUT off unless motorcomm,clk-out-frequency-hz is set, and with EXT_GMII the
DMA reset then times out.

ERXIE works well here. Without it, and with 1.9 ns from the PHY and nothing from
the MAC, I lose every packet, like Jerome on the Cubie.

It also makes a nice ruler for the delay steps. I stepped the RX delay through
all 32 values with ERXIE off and on. The 4 ns move the working window by about
20 steps, so one step is roughly 200 ps. That fits the 180 ps in this series and
not 100 ps.

For v3:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
