Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937033;
	b=zT4Uu4rWWUZVBrPGcMoRbWj4O+wTbZdGfoywKGFJmK6symDtoZF4a6vUWkGbXJyWVJTp
	 jtxPRDNNd0k5C/MEJXp5EkVBPl9Q6bx7QWhPof2UMU4teK7Yww+udjp7UfOSjt0EtFybL
	 T51MDcHAngZq4RmgKIb9tpMhjWe0pdWQJhEXNmhRRdq+JcseZ35JNRoJG+YTpdPalz4E7
	 oPS4pvJA1WiGZn2LjTUd2bbXJUrvVE4GCe2ttsdk7imczEEMd5HsbxGB8Fu+vtKFLn3Lu
	 E81jRLgTkzAfBTpj9qsaV2NIi1B4xD5mH1WbLDiIHNlEJy5gtJBYnBr9gpUWn4FwR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
	b=pB9IRCBfK7Ui4M6UVqB6WBXRd0NsBsj022qW6ZggQdUvNgFfZe+1cir9cUX60Lh8652P
	 Ss2OxYtN6e8WoGJTPEhVTGq7MflyMuX0nMkYALeZ0rXWQG/9IU1QlVKaqYdzBc1PpJ75X
	 3ie44iKBHZX8nTDyUXtgRIqYdBVXee35MZMW7lfDC8YUbxcDONWANYwq8dQSZcysHqKBS
	 Lr62sCVQPaF6FomqtR4v/2gSzJ9QFmMevhbuB26jV7haCdf65T2e+nyfXK/bz9K6jzK+9
	 iCrvALwD47ZQ60PpKMKKC7JmgT4XSCsuti6zq4Vl0o3vtlERd+iqCFGlci7xqbJAXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEsN17vI;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823B2606A31A
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 10:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEsN17vI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so357483f8f.1
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 02:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937031; x=1798541831; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=eEsN17vIOHu/aj8JDvLeBXoKZhrJ9qibJGx5mhabWEJht+Sbkj7YJanTmZ8ZSA8Y6d
         6dj5YxpgGh/e/iLA+9453KHPm1rETO+PYdkmzr6p1nYDhhLZTPAu/ND6jQ9538EOttQu
         R9StTVWakjhcsv42lGYBFe72EqLta3PUV3iy4tJGQw4cGMoyB3ZaFxELdCGJ/kRxjRi1
         w/O2s1EgfrfFnyjyUGQQJYozvyYBZ+UbhfGuPgtgl9E/UBxMPL/k7/bMhIJTV5clCed2
         +cDF5csQtDx9jl4JHKf9A94C/dmQ3vDPVOthyHECV5gAXqatEE7O39gHQ8R/IKbHqDrc
         vDdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937031; x=1798541831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K472DACk6MKDiGsc+ZsQSHwf1mA/zeRoFF2rEVXhznk=;
        b=HjSG6lJbT9E0dLeMihx0IWWNr8iiB1vgIUIQ8IyyJ3MHZmc7iUK6ukge7HV58Vv/Wk
         e3o+1ICKTNyEsTX59WBOa4rw0vU+TJQbeLpWzP4aoyIzwz2ZPuVFh/KRkiKJGlmTamCr
         tnaOQ8HyqJ1l04reni/Rohx5+VTyLE4lyb/qlQ2ftWdDyf17SL7liklR03H1qT/2mMkw
         SDVexQL2v92R3TgKJZ+lf5bDF26ZUMQMBPWWc+Z1ocJSn6gG6ZIJgb05SK7QF2hUz/FF
         fkehfA13gNXXQnHHPfIDMuvbteNnWyfDlKd2DRPxqnMIsQ28sVmZVShTkMVWUocbNSMj
         NefA==
X-Forwarded-Encrypted: i=1; AL+hErE29QCazosDXplPu7RExP1nrYvPnCijb1YsyecxCCg+QkOX2f6Z8zNzMGbDnbM3oij4U8HkKJfbbzjoeA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnuB9ZgZnqiLtk21a6zzk0q51hwzldvVKaMhgJcaEZLEPq+wlu
	c1FllA5eTxOgGT7I7zLzdDZnt+Ru1Vw8mh/VqyTAABjAOXRgr3RXlvFf
X-Gm-Gg: AZFdTZddG7MK9fxofB9Ya2IxNr3Pr22Ls//ukFYvuKN5y8IaGsQC5vALZmLDQTvvolD
	bKrn9MmwIAhs/H0N7fGyFt34Wwja/IXu8uRs/nXtHyFhTVd1LaA9grCKC885Fp2PLQjRfZVeHs7
	5R9n5ZwtjfExYz7MjCpzLgDfW/a1f80hs3hnM/0cKBrLOeBV3SJXUqaTG5Kk2DqrGjqVyRHjQPa
	YXdOh6HArUdQiGaXKJy28klspUAb+ZoaqLf4YElAJuhdFWSC18wY/Z3ycLQmSzDupaONUZYo4LK
	E4AEB3740l6emUHeg4xIYgtr9DX7Dk4xYUexWr91cLrnIrrxxC8XJ49GTCRX8xzNnwHFqA9W9eN
	2SlwU+vnZVZYC5/uESSB1fLzWx0JmJKrw73xIlXFMjVn0rlP4iun3cBQaLa8KmAVIC9BKzCZeEd
	kXN/Fnj1qWiAM0A7gRR1k1Ua9Hy/5nvn2dRLkx34VuNGmXoTChtxedoVXbZtY6ovKkCb2bbJTe8
	fMyoxQT4/cWVlSCLBapBHYOzmAuJ0lj93cXXoRg47bWWqe0jCLgpgsKSmiWMeS1KnAoIPdljFDm
	giVHfyw9nodEVnxbCwbKwQtSPXFBdZn80ZR42Ax0UkGoLZ14OfqbAiCy/5ebjGAPkJylW39P
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr2829625f8f.40.1797937030794;
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:10 -0800 (PST)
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
Subject: [PATCH can-next v4 0/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:06 +0100
Message-ID: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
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

Changes v3 -> v4:
- patch 1: add the kernel-doc of can_flush_echo_skb()
- patch 2: start the controller again on resume, also after a bus-off,
  as the other CAN drivers do
- patch 2: gate the clock and assert the reset during the sleep
- patch 2: abort a pending TX request before reset mode
- patch 2: enable the IRQ after the device is attached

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

 drivers/net/can/dev/skb.c   | 14 ++++++
 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 2 files changed, 100 insertions(+)

-- 
2.53.0

