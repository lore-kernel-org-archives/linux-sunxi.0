Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764106;
	b=nuvpk08RomjaLdY4AvggA1q5lEtE5WL8xFkNm2kMfzlWt2cJd9FV6vyIGIAeYfnmUdeQ
	 3BOmJM0fCUXZ+2PH+BK7l9sElI37TqIkLc3avKaTS1rYmmHzAB7EUuDM8W4tJfO1hUgy7
	 RrovQEYnZRKui57O120NJFT23y8WVFWK5+4BX+gdDJ39BNV49Jug0RU5JcloUUYVedr8r
	 FLR+LR9+vngTW32VOVS4HIV5n8eiChfWUl7cSxYYuMyHE5gLfGWvCusT5Sfi8OqeIDoK8
	 B8q4PkjxoC7rAM+PL8/d+mEhvXyfdxAordovnBjMpVOBj3QxTh5TSk5Lz8bwKDm6lYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
	b=RdHbNXusW+F2sw7ACfIZFP2b7B4V838HPOaTjLRtGsi3/77LpxubzW9yB7JwS3x0v6zZ
	 WPPRpUtOBoqpOWC8YEFI2CZuUHpPQ0PQf8aqrdhaaU7ayXl01fKsuir787mrwffBDJ7Dp
	 B+mN+XC9blXAt75pP1SVy8FsyT1j4VgCO5ayTZ1GU+AwDilncMtnwJvaBvKplm8wJ4i5t
	 MBh7PVFG9DX0PtJbzcBidVcFjWg4dx24b/p3DCkN7B0so9YzjLa+I61BITK8lAHumfHtA
	 TEB7y0PfZ5GvJIeku9qQVQL9zlZAAWVnfjM8yF4GbAS+H2S/qi+gUF0Am9dUXAstafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0I9OAi;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628EA606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0I9OAi
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a6745so299900f8f.0
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764104; x=1798368904; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=fI0I9OAiDTlhTxK7DcBFy8rBUThpkEnXKvkfb+zFkSVygJc8BbtuL6h0c6DTEnmKRx
         lRjpr95aWyrzKV5XMYXAdALiygb9W/OKflMbiTJPpAPQ8FHhfgGluPheeRvFH1Y/Udas
         BtEy5ZclA8uPz109gBjND7zQ3Z37+8KukpadUegtV2kllfY50ypeA07IdA3OEiYiey+z
         ayAUFp+oKtzPNs4SBnio54fsNgWGHszbpcxMy45iI44Sb2HEPJ9kzHXJB0x076Uk11Pj
         gEh//yCXsYazvYAzYnkBYfCuWBxpPSKzeZNZWb0M52TSHQHET87RexnZcgS6vRaLQEMt
         AICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764104; x=1798368904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=vmX2G206amnMLXaPmIUlLmv9OapxGE0yiyflPdm7U+/Q3rseyInFOyYEB4udkYNaw0
         lnfjt+cX/VEVyHv6qUGeD8MGcuzgDhd/VBX9yKHEtJ5CyQ7JUIsxdm3E4NSnFfUI5U5H
         y3xpcgU722m+4PrsH/3hFybfu5hKBJKCyzq1apIPa+7vx+Kht8F7FmNk9kZdUaE6VOb2
         UJAs5kB6zhtZf07a+IeKhAxSbInMEd96YV+kvbQ1tvGVXsLv+vCQtEBYr7FQtdEW+mus
         WenailyB+9O+cx3nogTRJgZArKj9ujF3Y5JwnZKAh01zxBEofFp3bCE3K0fXdRtSEioQ
         5qkw==
X-Forwarded-Encrypted: i=1; AL+hErHKB8gTO9yWt77gPf1jEfvvp/CAAX2R0/6RsGmYXkUo1V1+5jYp0d7pmetQmTfdUZIwS6WAo6QbM5UBkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrWuBKiTvy6bVAY4ItmR67U6mQjvE2vijVJQ5jevrbZNWlLJuY
	9S9iI6xKpH4e4C/mzzFAAYslwZyuJ+WP7vwvg7BR94X9RolsdcnM1V2i
X-Gm-Gg: AZFdTZdhwJmhQKKEybXtMkVi9Uv5czLNr4h5Tjcpk4Q33hs5eJuEfY2ANGCRYT/xOnF
	sV7BlnRoHgPoI0wlrok1zGgixiI7lA/zA4rV+JyI6StCL+jxLFu1MXNFVFuXOHh0WqRzKPOhdrL
	cC3chrNUXTW++JJbW5ckdryE2Kod91GSYm29kyVYIQDY1wVqNKaJ/11gVGhLLd9Qko6yRKi5+Ob
	iA/l/x5/xQipQJkCa9xusSso8lzHH8fezc00yZ0fiT5IeESdfncFXlwSvUazkK5ggCdykakMQtZ
	AJzCj7L/jlsC8gJ95UMl4iCV4w4V4yp+gOZ2/DSaEy+ljFV/e28HKTtmcOqaR44ffX/9DhMIaUI
	Sxyl90ty0RLbOXmSJGbvyKhTSFRg3DPkLazR/cTA9orj71FVHUMDexpMPr8plIIJgICEQbRtcEY
	N/mGG3kO5pCjZvhZrpS4JM8W+W6PNaz7chfNiZB0ItFnDqGriqRMCDh129OgKW/Jd+J02Vg43US
	apBjgWs/RX13iFkVkFOhkDtqafmDKsAvHVA5HGeG9sHcbW6ry0yLSCF4DOziun9O7RSneFAipbY
	MFuVdUfX5eoUaovLn+OQIQmwqmS7oP3jLBCLkZP99SF1ZanF9AeA2Qcr0KyBZCiE6u6NYW9L
X-Received: by 2002:adf:e8cb:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4eee1ec1c99mr5530543f8f.38.1797764103550;
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v3 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:54:59 +0100
Message-ID: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The sun4i_can driver has no PM callbacks. This series adds system
suspend and resume.

Patch 1 exports can_flush_echo_skb(). The driver uses it to drop the
frame still waiting in its TX buffer, and to count it.

Patch 2 adds the callbacks. The A10 and A20 have no reset line, so the
reset pulse on suspend does nothing there.

Changes v2 -> v3:
- patch 2: keep the clock on during the sleep, and only pulse the reset
- patch 2: keep the queue stopped when the controller doesn't run after
  resume
- patch 2: re-arm the bus-off restart after the device is attached

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

-- 
2.53.0

