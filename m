Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203125;
	b=AL2xjSBmwUCGS2SdNr3NkFIcOvb9EpVQFwcRReGNfmNf2uczsvwa/v/gz/0BwPzh6tIU
	 fEWVs0U94872omGM54Y2IYOMvFG0jtewSoU1V3+P5sF+OCmRzIuBbJyNFvsTjFCwjz8pK
	 3lOjeb1nprGISeftIOmJh3Ap9HPubsJDG+5ZiHzYTW20wUk6Q8BTydtvxGEGgEUQ6xlE9
	 NPxm8h02T5jaqTO+lEyQFZmY8uSeqYlkDXOEBL56Q49D73E89Eeji6XQo4XwiofwIhHgU
	 NY0mndHScN3OWbpc4h8z2iJWK/shIKj+itLnK4pMuv66pTwIyPMqVS8OtLp4DWeJ6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
	b=1rYBZJ5W40OEYhmMQ1K1jGx22TKdqjwfYRbsuW/J9aNQjjHZCxevyqewydoyV3U8LrXL
	 1XvrfbAhoNQ6moWSWNKIsVjx2kkHyBAvMm/0WOhPaUP3/XtMkJO2FJw1oN79EFwt/+Md9
	 1ucfkn/R3PyKT9Fgz7CkgaHe68QQ9VabtCTSCofaKm0UZQzpTxjl2NhEG8PAdd7Cox3/u
	 qqHfPO0pP9eI9eZ5/Zxk2A5ZdaTFhrsQYYpce41lMbxY1x2AECMnPBYfDHVuZKIQaN/Fh
	 WycfAsUZXd2X6+qbtsDkKg3l4TSUl4XGUGUUHb40w6OeouEiYO/Jda/SqKtxiVhP7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI53fcMU;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E380606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 12:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E380606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI53fcMU
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc95so158898c88.0
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 04:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203124; x=1798807924; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=fI53fcMUb1XSpriTPRM4HxXImtTZDNrLhxcja1BkcZpHXN06Cfm4hndVdVMnJ+VZoI
         +OBas6e9qIBUcXQyU3MVnyA+cQ2zuevxOwGEwpsalY7Z5T1UAzo1kgpcOxsIvo0OASJJ
         chYy4R9o9c64pGqsyNDSHJxGlrEJDx+Uts7aC9OZrk987p4ZqywTLE1pmtzDdNvBnd7J
         sZcUh+p0LoTLNNW2eDsu4dxJVDxRdstBjfBjjPeRoM7v0kkrdESkc6/0jMW1MDMXbhrz
         FnXOXDXPKqTz9yNZE5RHkPLjVgr4fAj26T6LsPcr3c88aBEGR7TUOWfrNqNG5traVRGM
         vujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203124; x=1798807924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=b4Bl93w5IpPKnmYOcJfz7I0uzW2gTIAx7OtLN9OX4si5cN8I3jr2O84jStWR2AMLAX
         XVS6snmJiFq1J+oh9V5e6ikFwkciJumw60FN/mf7VQPuWpkpT2WJtgjuNlnaAuy6i2Uf
         Az+/H6dvl+lo476FYeonyShfGKXVx/lPAzfIQFRfcg9P8/8xFCgdCPgNtcmn5YQyu63M
         n3E+Fwh4CO+z62Quqr5BraUa2DViSstpi73ri05itNtmrq7PiOMAq09OQpjcWRwV0yWj
         z6tMACirkYgB1rZipVMbOefmz7j+jK912K2PG/u3J7WDYsOtQA9JW5nAb4arF7KoeliR
         jIjA==
X-Forwarded-Encrypted: i=1; AL+hErHcH8E7LG9+JohDNGvU2fu/EuHM5bJadWrd8/rwNc5XngAUM8S7IiJJ4urwbnTfK3+NPPnffdUWOU7B+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUuULgb/8Qvbl3oZcFS+G89nG3TkSxqaENnmOEUgR3w3jxzKxe
	K6siIMFJhJ8gWw9dgIZWPx/rZ4JoHEBANR62MtkgDAwG17iIiduOIbOm
X-Gm-Gg: AZFdTZdJCeXJoes4fKvGgxQTWlMiXyyqQtYd+MJwW6V+sTwuYGt0mG9omsUK6epRZQi
	ybmvWr2eL/I5n9WSTy85yIIEiYno+yfxXDhSdyVonOSR49DBetH/Je7Vhh3jEo0cmz3VcI14nBH
	/IGI741DYTVXdKlG+41foVcYL4aegtXzj7rxuzHzWD7OG5GsM++oxbFsI5s4wDXAQ1LSa+FqmiE
	Gd7YMi9jfu5JcD3UsQihrQj5fUAguFdW0c0hV697i/zGX78xjvOAuryfWboX1AFcZCQ8191/9mh
	KzOzd9Nz6GJ+NC7r3iYlajyAHAqJ6qYV16CQ2FBRg6GQF5yxHG+8QZen7c6Fz+lt5AU3p2lYyHR
	l1P7klC1onlC3IUO0mAZQjhdwr9LZ7B+2nliHfteKvD7Yuy9/b092z7MZHM4AZaj2LfkVyA6A85
	UdIHc+XaptcPxIlBiQV4yBPxUJal/yKLv9ckwmdfcelLhZFdGhlmF6YTlM96pnL71z/jXSUP6R9
	fEH9fceJQPGYgqXxRM/ENxkaLt2+nII3DXUWf1I/MlSJ1o5pSiqjW5i9puwHO//S4i7WwksQY8F
	MQ4W5ol+Ae090q//C1sCjKVvPv6iAOL6wXix1V6R+2PTOy6KlZr4chmvorSOxmWOuhuLdjbsNvu
	73PySg2SsqziW+7i7eN9DE+O5tl/pw5aQgO+H2M5jhICo1pB/0uazOVAJ1A0sUiRiOtuhe8uvZd
	0=
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1c9b76f9574mr9632114c88.6.1798203124293;
        Fri, 25 Dec 2026 04:52:04 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm56683185c88.12.2026.12.25.04.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:52:02 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 09:51:56 -0300
Message-ID: <20261225125156.9655-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards?

My Cubie A7A (V1.10) is Rev A as well, and matches yours:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x05555555
  GPIO_POW_VAL      0x02000048  0x01045440
  SGPIO_POW_MOD_SEL 0x07025340  0x00055555
  SGPIO_POW_VAL     0x07025348  0x00000005

This was read on v7.4 without your patch, hence the 0b01 fields.

My SPI-NOR results agree with your Rev A table for PC: failures at 0b01,
no failures at 0b10. So please take my Tested-by as covering Rev A only.

I am happy to test a revision-aware version on this board.

Thanks,
Paulo
