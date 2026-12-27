Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370245;
	b=Lo4CvvUW+xZ1MYFo/91LkqTIO6teZTSxxWmyA85gjYrRunqL7+EM6FWAw0dvwQGVI3uo
	 bjpXpzU+7iP3T11wAfOduiOWpGXc1lIrJGNzQyHmJz+XpUYdj06qEfLr61c2dXWvK71/D
	 zFurVViXb8+x0/sPy4eejAM/knkFX2dKx3XXsu+0eHU2NHpbqF3eI1B5ws8fFs3rQmlN9
	 Vp4y6OoV7wmktERZfzK21eAjB5LbySiYeFpygUm1tPzDbJjEGVSRS8Jy8jLO9N9kvEetk
	 xWdGLYl83gt0/adTEjvZHo0VngZT6Qn9sSlMedG0pB4P/FnD+5ZP2TxTKJy+AZEs6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=;
	b=wu+oTEgiiUHjNc/cwVLYWVwTg4j1aOn4QHlY90s05k8jwD0c0I1CW1xg8uw0Q7PEeK1J
	 0fXR7fghH+sRtXKsUatvUgcdjMQvw9XT05PZxy2/8LZXefo0wRSlVx25DgYLeAhx3F0iV
	 STdWR+sc4shdj6xttrWbXtyuHzblte+iQKaYlv8DJgFXnJm+b99cMz9ytz6n3UT7DUjED
	 KhzfXTyBRzg5As0nGPuD8HwHBpb+oE+oNxiiT4xhef5YhA6EJZCFOfjWIPcdJj9/6Do+I
	 LUH/I47kmFBOeRVMKgr2MqRrkKl2879t2Gtq7IhMBfnSqkL9deme7qatthO+XsFfNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz6vkltR;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE2A606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 27 Dec 2026 11:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz6vkltR
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so2547558a12.0
        for <linux-sunxi@lists.linux.dev>; Sun, 27 Dec 2026 03:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370245; x=1798975045; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=;
        b=kz6vkltRRRyAZj8ZCVxYrxhBZKAR27X1AlhPOqudYDzeG/MJD39E4z/E8aTdglknQM
         nLMdwcobht+Hx0bNXrgSzH+aWUQZyS+fQnbGwZYydpoIUCzA98x+nefFvDTDrKQuJhGh
         PyhhErls8T2Ml5Auu2yiDjlIwJjWipp0hhNlmWYtuPBvh+MKetymbekCfxnJns0fLnSs
         mXVskx7oK/MfXqX3Xx+3fP2SSBDEx1VCcX+MAYzRvry4fRVH/+XqtU8hRK3dqVUx2Zny
         UuXudNsMNYEx8vFXkLJv/HRgn9cgG+ndySz/b4y8LN7Fw53EfQOla3pPq+YT84asv80e
         9HWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370245; x=1798975045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=;
        b=byT3epr9CZXUHjOnXtuaG6Y416+pO/ZsD7JXWVQRKJ6DqPnxwJVIn12M93TbRu42vG
         EzQUmYH4vPvTjg8BK9HHNeyUAQHiDlEXE+3E2ctvxZu2HsXV3SCAzUFvylr2tsol/zZE
         zrhOk5P3JyW6scw5ga7p6+wii+DxLda5iz//wLK/F+LvPynxMfmtmuQyds7qoUo+0ZLu
         x/t//S14ygyNhz3/ULNHIOWCw85VazqfctLqpzyDThauEJYFzbMXsrPkch19adClH7Nr
         6uS0LY8UqtBSXx9oXIiyl8kngakj6S4hAsOkZnTgFVpvmJcsqpVlO2j+/PV1yGZJsAmo
         pSug==
X-Forwarded-Encrypted: i=1; AL+hErHB4d9EuTLwt7gJpqjzKxrBRyPmwBX00mnnUGAGLc/WjPE4+DoKtetPZkwd54mhN0uS1pSKac414WDwFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHO5spJnfHk1PjQN/7ODPA0oaC14poH9TwEIIxUDEgARt8SJCdE
	s9ck0eNB37dx1b/FKrvjYG4+AimRmnSo8SV6c9urUkSi6XGJWYdsfvJm
X-Gm-Gg: AZFdTZdwSHJk36AQWBwYzPF7qbEFPe0bJMfNf0ns322dskDwTS941Hj9qqRm+B8IQEs
	bbHeu/gLLvZcb11JtZxnNh4vney4PkMoByRzdgfifqKi3r9zMy2kG+HAA5KRpY7DHX7ocPkJuAc
	PJIUbV+tfZ6YqOW6hO2vVAPv3fvDzIhA8i41wmVvEMt7g3TpNy7Ub5fcZ2MTS9o5MkNApHByTmG
	uwX7CGbDRosvYvHnsOj7fG5CEQDTHYjM4n0bDlBHZWAwIvV5knHQJOR4ta86ziXBFX6Xb6mDcLz
	n6M1UUWLC8xwa1cmmJFQyZRcB2EO81XLR2nA7RPZYVRuXKOxYSlAEtNwknes46r8uWnIACzlAi/
	i40/NOwMJ/IvG9KOIeHk1laL6ExxoWIBE/AQAHoF80KU8KGxT+0jxg4rEKb73a0/P5yMEyu3xl+
	NLFF6iMT44ZiptIV8oB9KmxEOri53SDIu/HQJEkginr69wcLwE9WMCOrpotyXnGx1p6ZFUNdsPj
	ASHCfSVRkMdfh85oKX2n/6X4oy9W6f0VM1rksGu7tc8yenDPYJdAoVwlJHboepPtC+XJ052HooE
	WyqSdPsFnPzhtkfSYxZ4YRF0RjvwUUMAuDFOxpHrmrP+AyVFsYojBxpIBaWGDofzzNCqeajoYx7
	4gqFaEtIpFrgRMIf7gYMAbDhs
X-Received: by 2002:a05:6a21:8b0e:b0:42e:5351:5d09 with SMTP id adf61e73a8af0-430dd0320ebmr10944594637.8.1798370244550;
        Sun, 27 Dec 2026 03:17:24 -0800 (PST)
Received: from leo ([140.116.247.122])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457c28d7fsm7984272a12.7.2026.12.27.03.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:17:23 -0800 (PST)
From: Po-Kai Wang <ascodeasice@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Po-Kai Wang <ascodeasice@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Randolph Lin <randolph@andestech.com>
Subject: Allwinner V821: sun300i prefix and compatible strings
Date: Sun, 27 Dec 2026 19:15:44 +0800
Message-ID: <20261227111623.4047143-1-ascodeasice@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi all,

I am working on pinctrl, CCU and MMC support for the Allwinner V821, a
RISC-V SoC. Before I post v1, I would like to check the compatible
names:

  allwinner,sun300i-v821-pinctrl    0x42000000
  allwinner,sun300i-v821-r-pinctrl  0x42000540
  allwinner,sun300i-v821-ccu        0x42001000
  allwinner,sun300i-v821-aon-ccu    0x4a010000
  allwinner,sun300i-v821-mmc        0x44020000, 0x44021000

1. Are the "sun300i" prefix and these names fine? The BSP calls the SoC
   sun300iw1 [1], and the A27L2 binding patch uses sun300i [2]. I kept
   "aon-ccu" from the BSP because this block has its own PLLs and feeds
   the main CCU. The r-ccu on other SoCs is the PRCM CCU.

2. If the D1 configuration works on the V821, should the MMC compatible
   use "allwinner,sun20i-d1-mmc" as a fallback? I have not tested it on
   the board yet.

3. Randolph: the A27L2 binding patch says Allwinner will submit the V821
   devicetree. Do you know if they also plan to post pinctrl, CCU or MMC
   patches? I do not want to duplicate that work.

I have no user manual, so the addresses come from the BSP [1].

[1] https://github.com/Allwinner-Technology/bsp/blob/8bd39a11cbed347483cf7a606163d7575563b8ce/configs/linux-5.4-ansc/sun300iw1p1.dtsi
[2] https://lore.kernel.org/r/20261116003937.1776888-1-minachou@andestech.com

Thanks,
Po-Kai Wang
