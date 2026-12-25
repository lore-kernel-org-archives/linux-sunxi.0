Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184878;
	b=DGqNO8wt8c09HM0CEKLTjg3VIirmrCMC+zDPnHACTc5Ll3SzbvvwIwReI1xnR62h6OM5
	 ugRkpTSTJCcYuQ83gJPymrEYBruyEEyQ3mZWN6PNJ1bkVB42Zwu6njx6qTQOTBGRNyOOy
	 x9GOZfoqV3hlnrXifs6xnH4GQgHrboKGdfaTl4cm1lQGk5bat/PeXo9IEYwdgypjkV6EN
	 BvDzSfOCpb49fT3Qia5eKmtW8GNGBTGbGi1f60uoMk27Ql556LHEsDjeHWs50Zk9R9SSG
	 WkbqWd6Ct+86f5sPnJj+LoxrJv2D0CUVHhuHzHSBilfhcEaWttKJzKSb1GLh9gyw0Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
	b=2Au19fSO4TNpv7bb10RHaTNp2R+WdQrd0fb5WyqPDKnIfahey6TTuTsxuhczRE9c6k1j
	 g17fc4bwDv/2OmNfE8zq0KGzdktzIikJGaNzMuw3cMcIM4JY6Q9HuV3nY4JpWHHBsTEiP
	 IZVQZU+t5k7wYma5m0yxl/V3Ay12JNWBZtbPExJAL9g3puZpKwf42CHeYPRD4+H/Qi4kC
	 157QRDMsYJlaRQ7hpfEho8g0QJsCnWmAGZKx/ZGjBaELwLD3SikyFR+fp+i3eKO7FO3hO
	 nZmVropzYJlOkl3VxoPkxdfMQ33OlUfKfBB8uviMOW/LyOLyYtWu0WrF5m+FV8getRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k86DjmOq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D658606A320
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D658606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k86DjmOq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so3391321eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184877; x=1798789677; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=k86DjmOqH3D6f0CmBk4Dh6xAyBHJ4Pz9M4EKdhoCeKWULP5xTOAJX5AI7CnfzHGAOq
         /yuA45N/sRh1ci8BKODyNRx0jwMmD3Ik9IWH6vYtL/SNxC7W6d/ffrDO8LTwKL8wSTkm
         CUxW2Q3gVWAtb0pSO9N8eymI0t+VvRRv2cOmJueu5M7DYJYEn1/BiT/SHMdvah/DNWBm
         Cec3/z8PmlTfNwStyjf5JtkUqzfnqKdqg4sZdaNfdST4t9DQDlwgtw8wrO0GdLt9AHf5
         g2gJmc/RtEhjo0GCAjbX6Q6cia3WJeTHf9UTQofmb/S7nUBm/XtB77aG5M28Q9mVgxwP
         9CLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184877; x=1798789677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=O+wDtRLQhzdLK7+y7c/4cUXqDVgEv9JC6R3f4v50D3XXqreyT1dyVvTuycuk2gZEKq
         sAukSDe8Q5u14fwQTEJT9O4mSmjc8KqMkhYdUveao72Sr96QRguHSn3GI6Zevv3YirBa
         +ogwhL/a0YxdMaGtW5KljMaXLbjHNTBcO83I0b3ZVc9jN9UOm3NQ6COU2JBRC3TALl9o
         q2wfhGjrbwIgpEVNLaiVJGt5Mh2xBS1RFp02LRZZz6ljlkPOPfQ6qVem9iUD8qbDjaxB
         81D43rjmQ+5YkxKChAQ3hgBeurBpIOQVL8Mm+M5NjqLtBA9EgRperC/2mXQW3+3YkYlt
         AvSQ==
X-Forwarded-Encrypted: i=1; AL+hErEPZ/5+L1EsX3j/2qjfYFhiEC8qu+6dLIvY0zemkNjPHZ/R5goYd0ToBTsdGxed022kvWKfPiuqGQ+8yQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQVw424glOz5bBEEwBJwFkAVl/2ZWxSzDgGBsxDdl9f2qO6reO
	TupthB8i2hzGS93Hb4VwX/ggqm2lqJETctVqKnLH0TGl5Q4zYFHDLXii
X-Gm-Gg: AZFdTZeywOGrRlXZmT5F5YoAKKZXDr4iB5hSOhEuWMyoCTJwBkbnL0qgs+r2ssIe2Gv
	zMelKLcdZrBE96L/Cx3KZ/GJJwUUmnE2DP86y5ill/TThFDzaYTlxekfdnBjERCCXnIhpmjm2f4
	xWzqvMTourkMsG857j4id64eNkP2OyR2bIcEJL+5fNV1fWbFU02sOhiaOHSWBWdr+wvRMv0VWpO
	hPZd4uDZgEH2l5JHwdCHbnTEl8wPxcqMBL0k0X+eQEKpLJDuPJexu2PRlWBIykOOZC2haE2NjeT
	PPCHYhM1F7dh/ZtF6Wgf1PuixwwMk73LMDhgkAsBnBKEiPN4vVNfcSuZO6BlCPYatupdz7XWpHW
	4+GS4ughCtZhNjBv7+yDGx6d5LnGTmnWAlH33OkxYDekXtpMp1DPfREaqdNqCzJPfMDRS0o+f3n
	CM9Fgv0U1Za0YrKo1eleAWP2Nhq/qK7ei+W5xdD9vucfQxl5bd6g0z7uTK0esu0/YWh5Vim3s7z
	KScQls1TO/ZRzk0A22c3mo1uwG4RlSO6g7i1uhwxEel3nJq5VmjiDOdhomCPLWxip4Z5ovF1VHN
	XYclhGwrBWm/pgjLHd4FrutU0aTGEVrwg+KzhX1hhXgp4Po=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr2301126eec.9.1798184877349;
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] media: platform: power off CSI controllers on remove
Date: Fri, 25 Dec 2026 14:47:42 +0700
Message-Id: <20261225074749.299670-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These five media platform CSI drivers call pm_runtime_disable() on
remove without powering the controller off if it is still runtime
active. Because pm_runtime_disable() does not invoke the runtime suspend
callback, clocks, resets, or regulators enabled in runtime resume can
remain enabled after driver removal.

For each driver, if the device is not already runtime suspended, call
its runtime suspend callback and mark it suspended with
pm_runtime_set_suspended(). For stm32-csi and cdns-csi2rx, moving
remove() below the PM callbacks is split into its own patch. For
stm32-csi (which does not depend on CONFIG_PM), guard the call with
IS_ENABLED(CONFIG_PM).

Compile-tested only (x86_64 COMPILE_TEST, W=1).

Cong Nguyen (7):
  media: stm32: csi: move remove() after the PM callbacks
  media: stm32: csi: power off on remove
  media: sun6i-mipi-csi2: power off on remove
  media: sun8i-a83t-mipi-csi2: power off on remove
  media: sun6i-csi: power off on remove
  media: cadence: csi2rx: move remove() after the PM callbacks
  media: cadence: csi2rx: power off on remove

 drivers/media/platform/cadence/cdns-csi2rx.c  | 32 +++++++++++--------
 drivers/media/platform/st/stm32/stm32-csi.c   | 27 +++++++++-------
 .../platform/sunxi/sun6i-csi/sun6i_csi.c      |  6 ++++
 .../sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c   |  6 ++++
 .../sun8i_a83t_mipi_csi2.c                    |  6 ++++
 5 files changed, 53 insertions(+), 24 deletions(-)

-- 
2.25.1

