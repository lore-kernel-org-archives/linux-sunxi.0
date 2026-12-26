Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303018;
	b=zu/5/WG0J1PCqWd1H+/+G0mTMOwnFWDXEDaUZuWksG8e22SZftK09HCiLyFNSUiyJ03Y
	 YrSxJm2YGRYK4DV3TSlIV7hZdEYXRcLTdq90dPzNkIjiEXM/5unK3cgI3y4OvwXmUBHSv
	 iaFa6zfawCP7e5P+wzHQczTOcldzYeXlOvk89tFqIFtrWKWsoFxlELj2ZGw9NuZIzINyo
	 mk++JLVbLTpKWpBJ1MCGoSIZ/yFUCAOKq/rdOoA8bLZkRTiVOVrhtuHW/i1Kp7+bD2WMe
	 8faXWZzjroRE9+zH8isnBx7rd1CBMQXMEm5O09MGquFCssApgAyfTiHx0kTt17kUYpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303018;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aYQO7yKyIfc7j9bs8qtqz25Iz40YBo8GYKvE5r3zccM=;
	b=nXS4I9PjpVzF6B/crj459mRtKOJ6zpkQG/dUiKg2gs0XBbPPH8zF1/Djw3F4wJZNLHVw
	 P1PvAsj1hOXsGcVeF832UDjC5xx15UnRNtJNh1BQz+pe14d5uq+HsZuQEtt7U+KoqJMDU
	 /2f1wo8DO5fwe6GHR5gzKys9GBbHUK03wbRnwO7J21zYPVZ7LKRcyccd1TxXcXb9FCV+j
	 5XLU0io7j/XYqCAGkcF39nPFvkRviqdZ8q2j4xr8UE93oPFvDkbuojiUBS3Dwq1+LDwit
	 A0hWxaAAIj6sNrJjmX1yA/xHbZ73M2CsTHizsC+Srdj7SN5Wave8+UdPFBqyML9QvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VCPrPOyS;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C3D606A31A
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 16:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VCPrPOyS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798303011;
	bh=aYQO7yKyIfc7j9bs8qtqz25Iz40YBo8GYKvE5r3zccM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCPrPOyS8r4ZGm3qzKTZ09bdQxF/g+VbW0Fc0BCDGyVmzxLFaGOHZkl7luA1zZztU
	 d2hDdotVrp9cPMUz/yPSU9TAQD33oXH3kC19lU3+xrMixZsCnHl8j5Bk55uzPquw5L
	 vIY3xlXPPPUmHzIeiQt4eiXUHucHctGsL0GSzk1Q=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 8E406E3B; Sun, 27 Dec 2026 00:35:36 +0800
X-QQ-mid: xmsmtpt1798302936tcodsrz97
Message-ID: <tencent_5D0314F494C66D99360D1554B1F97AC4BE0A@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iMZnzDHcTuFrc8WeVo6Q8ZhF3wWspbJgG10/gnd7Ca8X0R44pdZ
	 RnB1C41WwazrvpxRAUcI0pUXyrlgnlD+ClYhfluNLDCpHCMt2i79fDwx1AI3epzdEtMo5Gy7Hv0g
	 epfTWqP0r+2F5PZi7iw8P8oPjXe/oeH0dVX7ABx0+1QnQQrlYXVGUyevqrRkfGxvw+s/gxAIssxj
	 Gu2Y/6a1VdI0SMrvQvcZf4qGBLZSorfTjvYQu9lD5Jo8A8mx70Z4kHaXRMqVdSIO3U/yjhkLLT8b
	 EzOksRU0L7EsPPnvs55jhH80VN1r8DkuiYOikODF3d7S89W4LmeRFbwpDzG8dljvFDnTevaEESSc
	 FO9hRuA8/FmsU6eplUuVM8XRtuVLe259VJCqvVWDUmibBT/ueiliQ60/fKgFFO1fqoxr3jNYKPvG
	 hCehmrFahclIF7EE2+WV0/vcMNf1svHmFzXa7ptLiZTG7w6B/FtHedmqKnONuH7TEm7gwRFMMOMi
	 8yfI0NftIzwXsyJ1VMIfzMRD4zBO+2AkDLzVjU1UBr58oqdaMsjgxAWNqL+IieHXDJJVCm3CwrTu
	 Bm7h8JGQDffDCc7MNGvehvnAk7NNPpl2zBC6zb0I4OrpKO2CGzBvhRW/J7CDuygzBoctQbfxktd7
	 CV9HsGVdWWBes+5M6WbfW/1r6UPNQYnXSgNKT4f39U7yiDKtIh3zZynez0qy0Ry0kQiGPYdhWjBz
	 bSavw0eoo298DKVRJRvNrwHwRAN0KsGqmpEByciKYanTvDeAX1Mf08rEWqCPtBKJuh9xvgoCTmq2
	 mnHSa1qcTieLNN6xkPUJqr9h8gMzSL2l4weV/ml6t1ofDMM3f994duX325bk3SGDjgix1oZZDndV
	 bArocM1aRyLLHW4a0idQ+kyh8pF5kGQTjY0skPiP5kV58UOzZj6e4Hl66Ljw9Tm+JMAHCq5triMU
	 n8rWJn/uxqU3u+TdTCzg2QJEmzFRs9VZjbMa8bUImEkya4k9V1r6qu9Y8Jz0bvcezVUQQsRyH6My
	 zEJEj30ZGUZq2eoD6U+5XQB0uu5iTW52Jz40co+9dFueTaVwwUxDaqiFh8OVw6R4OKQTRoslLhKo
	 tA8exhklVXhwZXntRbksmNAJvW5w==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sun, 27 Dec 2026 00:35:35 +0800
X-OQ-MSGID: <20261226163535.17289-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226152142.90562-1-conleylee@foxmail.com>
References: <20261226152142.90562-1-conleylee@foxmail.com>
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

From: Conley Lee <conleylee@foxmail.com>

Please ignore v1 and v2 of this patch. The test results reported there were
misleading: the "0xFF programming fails without scrambling" observation came
from a contaminated NAND state (residual scrambling/LFSR data and an
incomplete erase), not from a genuine program-disturb failure.

I re-ran the experiments on a clean, freshly erased NAND region
(0xC0000000..0xC1000000, 16MiB, 8 eraseblocks) using mtd_debug write/read
(which does not skip all-0xFF pages), comparing scrambling disabled vs enabled
with identical kernels except the NAND_NEED_SCRAMBLING flag:

  Pattern / test                   scrambling OFF        scrambling ON
  ---------------------------------------------------------------------
  alternating 0x00/0xFF pages,     MATCH, ~4000 bit      MATCH, ~4000 bit
  read x3 (per 8KB page)           corrected per read    corrected per read
                                   0 ECC failures        0 ECC failures
  all-0xFF pages, read x3          MATCH, ~658 bit       MATCH, ~3900 bit
                                   corrected per block   corrected per read
                                   0 ECC failures        0 ECC failures

With controlled conditions, scrambling OFF does not cause uncorrectable ECC
failures on uniform 0xFF or alternating 0x00/0xFF pages. The Micron datasheet
does not specify a scrambling requirement, and ONFI does not advertise one.

Therefore there is currently no evidence that MT29F64G08CBABA needs
NAND_NEED_SCRAMBLING on the Allwinner sunxi NFC, and this patch should not be
applied. I am re-evaluating whether any scrambling-related quirk is needed at
all.

Sorry for the noise.

