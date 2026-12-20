Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756270;
	b=ohF6hBKfyy+10OK5+9djUUIAQtfAhx2HtFeDkXzmN6J38yfo/GlZVfzZguVrj4hl44KH
	 NaJLUwSlxwu0BXoxhh3z6r378CCBSu4UcT+b+921C6JV/FoddUwrMZYGwjwMxInrpbe/R
	 EjuHk/A+DIQYCp/ga+SYiSvvFbpTAuFoXptFASibJ+WbFh84dPd7VJHkmLOHFS4dVAWJc
	 80uWmBS5FW6xr6w4WOAxzjQg8waPFXNYfDs7gSJzG1IyG7AeHsuk1E3Cryk7m6N9anazS
	 r57Hne7Zj3AA3Fa7GXx5BWBdSjqh+pQUWC5ui5XF+VDqpxQkbt+BI7t9sRdXg242oNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
	b=adckQQuGRbXjaiONWPnm24LD6ZFS9Ns9D8XGZiqzWLz9fvWs74XLW1wiTKbZ0ezoWwOc
	 3lb/HWjgTHOht9VhGma3SVL01rajvQdP9oOrU18rSj/ybVaSX1eAecubv68VO6kAIRXNO
	 K6eThgj4PITaNoHpiiJZ4y1HHLesvO00oA1AsgJTtDq3The96bZvxVLCzHCU9wJHwP+Jb
	 GXseVKXFoapJDdhpxM0IGmWuonk2W9/tr1a5ZangLtH8LdU2i/keD+hP6BJ/mumQWJczY
	 MRoZkAhK7bze3im6rayjwN2dR1PDccrtztLXozIimjmbB2YUlwxi1uOyhilzdGBuM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtitmzlV;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E25B606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 08:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E25B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtitmzlV
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso608106f8f.1
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 00:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756269; x=1798361069; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=NtitmzlVxyOOdYA+0r8FeLxX6NjY/uAPxDGkzRw25wBU5ORXiu08vRehrJtpRzFrMr
         6uqKBfJ8JhdBOtcURZ1qLKqjMgIKuAQbRsZKHJG7TOmh8GJZxN+bUBgPArXyLf3iJk6S
         YDZs8kk6Me4CzZTWzGdvm+S49G/ekWf6+iJ3keH0BpBKrLeAs5z/Xn9xS3wjG1sAxVyk
         WmeSAcVt08hXJCgDOmY626y0PDx/S+cQEF4JLPC6w1sYpFp/arU2udr18uY2pXL6DrFp
         1uOk1WLnnleexs9dbcszwau12SKt4HFu2CFhIApFCy8oE6+HNPysYDWVd4GBlKKa2lzf
         sVFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756269; x=1798361069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=i/po5zEL3zrz9Ys9OG80GR2Un2iw/fs7lzJYMRDUHS6tapUmjdLegbUiKrgtsAOkZ0
         XOQRThSjKEl4WhvJ3QEzKf9KFRyV2bbzqhvzgRVdBznuB0+Ls8icgNNtqq3wrRoNv2cQ
         x24M6IlxEbmPhM1ZMB0JVptF6/NNzrtDByDRs2tspBZpzq/IrdagKtKA6QF7V2pJt+3X
         8+TSB222JrZ475V5vb+pIqRPILdH89Uk8ab/ScYkg1mnkkOol66mRUbPBboDd7MwC2bK
         aNcc0AXtC6xSNTgNIGjLVgzB5by8JlTXeoH+kM93CD3vXsYXOEFacSIo4wDFEExo/CMD
         tpcw==
X-Forwarded-Encrypted: i=1; AL+hErG7nQvPido/9lOGKVSaitUr+LVlwaTEqjtAZXjKXzlHs3ki7S+Rj0ZBD/QsTFI8yVnoKHbLLTPUWNOv2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGSCP7/PoifcJO/QSwJExdixu2xfG4CGhvdDiVHBvZ8skJuz+0b
	X5qEwHc+Ke9Wjf61K6rkW6lufsg/EV2tX5n4nGOnVKizusU5gAwynLzs
X-Gm-Gg: AZFdTZcttxFLtrl0GJ5gtRmM0wrZlWZmaNRspBfIiXZdjU9hRyxg5moooo6+HIOuSrd
	AnPx63KBcEkRujK1J6y7Y102MWy4z7nuqdviUb+AY1biP5dThUeh8YbZHCPsulsLZn3zkDkR3BP
	lqSXaqYEOHc1XBq0SIeBEIT0SiclmZww/3fBYXuFpFu0rA6vH7/rLB7rgBNhu5f6dKqcrhU853O
	W+YVKXjEJtsSwLAHsmivPQG3lqXyWqrH4HwmQLhAtG8bTWQYlke38qlmpJgSU3zZWoSLf18z7Pa
	eYO6pMRMtTZAvIU1HsJn66Fc6AhbiUR9aoYPeXS6O7x7/Whxvaq674Dbc2HAHE3UFQHPMExK4nq
	bnJanVfIXEWb2d0TDxT+Hr/kk5AY5Y1jPs1sVUPr615Z0JpY3hreaqZYrqTvw1NND0G4RE5G99X
	evSy+uF492hWGtOyRYtKLJxDr5GVit+3qQi+ci3kM42o0odZK26lS3S7OvM0NGM6UBaM81hzQVz
	bqhHxSw1ncNrXOlWyoh/sLm9x1FdcbPspXfvQM7yxg9IrHjGyhkPYF01wsXNvAUZ9JEL6xBpdbx
	xaqkpBymTLn+FFra1KhmnReIAzDTd2lFtu119d7GyAZET/8F6h+PmLP4OZqz6Ivkx9S008S7
X-Received: by 2002:a05:6000:4a0a:b0:4ed:ae18:d4c3 with SMTP id ffacd0b85a97d-4eee4625afemr6436921f8f.43.1797756268674;
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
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
Subject: [PATCH can-next v2 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:24 +0100
Message-ID: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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

Patch 2 adds the callbacks.

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

-- 
2.53.0

