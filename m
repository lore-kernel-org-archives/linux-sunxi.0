Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265078;
	b=D78KxGSx+NZIaOucvEK9+jqFbme8mSDQlmfhoFkmUIDoVFYJj2SNZIqBLX25NGVAhfC8
	 sTY/Fu1pHmvq5n9sR0RobfS2m58TiMcITmnqLMXz3WNSaNZvnMJcs9PfRZksXLCBmLyCc
	 /EodSK+u4ThGb1mcY6LGhg4pw9rKE9n9UnFNjMccwoCEzhZYqGr7UnCkBhUat8WgzsYB+
	 OIkPSOjO65tVq/Kgg2Iiyjafya+EBuQqmSlTDuuSXtF06LJRhHHenOUQYjlQKJaxihbBf
	 IzAVH+tRcq1VLqD5n4bLQAH6u0+ajUA4O/vqe81r2s8FpGCAA7db3Q3quQSYv8zH0bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
	b=ftXfuUCrm8TeuE4D+e0hm3IY/pSxbZ6HUCwb1BVSoMOvbI3VagqHVfs1unjfQN1NlLUK
	 8HH/Yo9EyIo8nqUn9FuTNawvD8In4ews/IcKZff3R8YoJ4RGWKbUvGw3EfbVeBiZFtUQS
	 xMF24ffG5f3sSySWK1XMe3YvitVxPbJaY/cwgsc+En+fzop+lh/93o2tnOmNXyJcirIyX
	 EJnICSyi/f1kmU++dZrIJSEiaH5dM7/fpPbhFNM86CBXwtJlqw5EvDU5nOgE24xPsjSW+
	 WshcsuNYDYNL79qdKlm3LWdFGgUmyjTwBo0W+NlRcnC9U+Vv3hDSFjUaD3ybcqRN38g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfNoSmYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583A4606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfNoSmYX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB2Yu2658611
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 16:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=; b=QUw1wBfsD7c05Zgy
	sHE7U9OV0YelO67Ref9PiveBwAURZw7Y7Oc4dwKE7DjLJQJMvlNnwb3Hy8yVN1y7
	4N/pKTuIUuhkQTiQoC8VAwqgSUP0Bz/OuKgcAGwdWwP0OZVM1lrs4mEwIH/lxnja
	Q+13IHXt9nHX/Vs1eLadGaws0acZkNMKzySyBESEOc88df5hEB02BgC90Ev/rDxz
	kJSe96JVxWlY0IyECxvRr1Kuom0REiaVzlLmfvts2fQCyAWiFAIHGgOdfasZI3pc
	pUQuygXB6cXUo6JBexXD7wIdyC9/5O1itzknmp3W6WeGph54pekilUIlBU5Jx1Kf
	6hIKiw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1y24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 16:17:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso3137106a91.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:17:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265076; cv=none;
        d=google.com; s=arc-20260327;
        b=es63OSu6GjmikgNvfP6QqnmPn1f6vdvVJXACVO1Q11Q3B5kz4B0ArbKNNDV3EG9K4P
         cDcmhc8m+SmV/EinEPt8h7mho31/9FNOt+FNNwW/QQtuaFm6BrxZJDWZDzbeiIYEniHm
         ovi//PMg0TYYFGUSgvlmbAlX0/3+k3cLVMLWDk8aoQfQVpuoxHAZcz0JUlLDtruRVk9/
         FKXwttrAJTG+Zfy8BUkOgRUz+is6Zp5UfHz+Hqf5dJzkLE24g5SopRHBWJvtkcKLYdcC
         BGXItbqqbklXNaGOfAzqRMY62M9fOUVK2HvhAeTV75PihSCZiyI/T7vTqgJ6HzORpFqf
         gILw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        fh=zBYSJ8lnrnPP+qeS3FA1TNfukUruIIo4vdU/eu2zxI4=;
        b=RZs2X8j57ECu+UMEi2OQJXK0qsSxybLioPwqJVx/baIdR3bKyNj75Sr5vkuQsKLmNb
         76KQ4iCC+5qMtgt30y3XIl2bGfy1mUZmMPZ0RKWoc+90hPaKz0fbayh43tLOLOjxZwkZ
         Bkjj5bMcANfTvv7Ez1ppMX/JXQ0xubH6FwresUXFDFoWjYweBrVZ6bN4RGl/uSI4bIuh
         XS4N64qDf4AOYBVTdMiY+633UCxA27ueV+WFi9HfnwN2ncR/OwysR8wrfumzvvdRmqJV
         cYa0yKn/mXJ4//W4cdchiV+hycsCn5EIOCAVDStR8iKOx3sMRs/nMiTnr9GZhFO/4a65
         hT4A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265076; x=1797869876; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=BfNoSmYXcWDWXmssWS8BN1Wq75WuCglTF5h5XlUlGrw+2SSV2FV3AzigeCjbCXpMXT
         F6ooTYK+hkYcZuW059AtULTZMI3UEkGuyAe0qnSdIbXCC75+05PX00RwO5QSC32BeyGl
         uWvXTerv9riGfaUrlTLRMGIzpkMhVKT7yraL9J69b8T9QMbhHBR1nWx7cCazQ8iimj0q
         pWOX5NqRl+Pv7u7qA3JqxVoqrNig53i44+YodANZKBy5z8yNFvIrg0PtLfop1Rj9pDBF
         wiy01ZzHyAL7aLoTHvO1y3OZmJzjV+lYO9qz09489P6cISsiIZjXGf5OcOEb8GNByzgw
         MUpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265076; x=1797869876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=i//7njiuOfF4nSEqhxgFVvVU/Vq9lBF4uHEYpHvVItgSu/lXDyPVkxfXnBnro/eNpC
         T5zANotwN5SuHoQkz49IRp6aBikFm6lfCPD0HPueOuBt11hi8p5zuvfrxdDz0gdjSGH7
         23yJnhBMxvD+nR1yTn4OpvcQl/L80Hox/Li1pwjS6JXFT8TBFHh9ywZQUbsiAn4k0Nrd
         n06lnG4Z4MmCAQkwFiP1do1Btkuf1W7WM2Zedr91xovo5yxXwujg/M0DqZdtY2Stk1gP
         OJ3cbMra4Mnu2GQbSTmTEyeH1HmqEXhUqUIDAgrrKwGW8BYmxoWLgX8v48PZK8B8BO4r
         JNYg==
X-Forwarded-Encrypted: i=1; AL+hErH83Zvw0yke3D36vxYJWa8qn0Xgr6Uuq/NPIc4LSJgzbj8c73ntVHG/+oGiQrgEoBwhkBxd0dcAYCeLxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECU3TP5CHcAzQgvd9K4bEvOqL4htQ0KmD2hZQ7KlRG+XbkQh4l
	JSyzZLqz7cdjrdyP/pWFVpqVf6WqFebTgDZ/kL/0CelnfTMiM9q0O6pzsAzBuqbEc0FbVmSEhHC
	fqauisK/dpc7pN7h0k/SBf6AdABjk3e/96ftmfuroLOwQDbe8snJGI0oUsZerXgrWxosGBsb0EW
	IjS4Psy+rVvMoDYRyrl6QPl/wSqCYjRBXeVZytLRyX
X-Gm-Gg: AZFdTZclnFq/j6PRlNRzLsp0lGKwTDQ87V0G0mqPLClCU4EBMFxMJLz1A937l0Iirp9
	oIISxWg55tDHNMwNe7JSOlWc/EKtCb8VEmJgGYZxK7CN0zP6q9ik5XWmpRlNVN90U96dv7tR6bE
	YNs5pLpajsCY6L0/WfE5yfxwO4vIWBcHAgYG/zQhsZS33EvTrtm9OCIuBI+TAXlugUDP5K
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr5097173a91.58.1797265075715;
        Mon, 14 Dec 2026 08:17:55 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr5097141a91.58.1797265075143; Mon, 14 Dec 2026
 08:17:55 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
In-Reply-To: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:41 +0100
X-Gm-Features: Aa3M54qVp9gz1ahecVg6fWqqlKYUC77iZwxPItqyMAnXRz9QdGQlSi4-O8-v2lU
Message-ID: <CAPx+jO8F3Xb2uK_R-DGaZWtPXTxdsNwjepXoeEzn8r5fmZB3=A@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] mmc: sunxi: preparation for A523 UHS support
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Samuel Holland <samuel@sholland.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Anfernee Cao <anferneemelokc5@gmail.com>, linux-mmc@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gZ_EakQsNUW8u7vJDWC8qPOxjNs2brpC
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2016b4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=V8I_DPxh-XBV8yLgCisA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: gZ_EakQsNUW8u7vJDWC8qPOxjNs2brpC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzha03cZOnGEv
 8reXpeGIxPr211YLwMQ+xYUHTmQe8v6DR2qX484nJ8p98RHpY2C0mxTMl6mSpQ9jxQbnS5NzfPf
 chYVqCkuutc3AcDinybucLFNmTk2MXadwAe6Q5GL6NChdFrWeNnLxws6otHTKK1YTnbZhEdkqJH
 f1srAXQ2pXAonKd6S2gMYRTU7QrR7OLmZevkG3f6ROVj9/atwi7dhQSx9DTCseCazmj4dPzF874
 26mZpgF2TZIN7GNU29VndiFKDyrpR/SXBURytxlsGjVbDfsUhsEnisl+2craKb0xC0HVMGdVkBH
 ZssrXYNVuuH0CodlKUvS6r3MF/jh47jhrF+ToyuNn+XHzDqijoZgH8LZUmCORrFCj6eTJAsezLD
 3sluIcG0+9/y8/GjVu3MAfdGJ3k24VrMV7ugFjIFKzwhDngM4Q3QvvbKQqo0c7hINrP4l+aiZm3
 7djZgvyk/fG0qKUQEvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXygjvYZd+Zf3c
 RGq9jIxu9RvreVxD8b0cjsB1Tm8SVbNmqldI75Ulj7lMlgKMZJb5OIQLMcUxUqexGI7L4uw559O
 NCXZNAu7hw68VjlvI0i2o3p8/mcvRUA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Thu, Nov 26, 2026 at 7:30=E2=80=AFPM Jernej Skrabec <jernej.skrabec@gmai=
l.com> wrote:
>
> This series paves the way for SD card UHS-I support on the A523, which
> will follow in a later series together with the A523 clock phases,
> delay-chain tuning and the PF bank supply switch.
>
> It improves the DMA setup and error reporting, which the UHS-I work
> builds upon: a DMA mask matching the shifted IDMA addresses, IDMA
> descriptors built from the mapped DMA segments as the DMA API requires,
> and CRC errors reported as -EILSEQ instead of -ETIMEDOUT, so the MMC
> core can request retuning.
>
> Tested on H3, H6 and H616 SoCs, on multiple boards, including Tanix TX6
> and OrangePi Plus2E.
>
> Changes in v2:
> - dropped patch 1, applied to mmc fixes
> - rebased on mmc next, which now contains the probe error path fix
>   the DMA mask patch depended on
> - Link to v1: https://lore.kernel.org/r/20261103183030.81078-1-jernej.skr=
abec@gmail.com
>
> Best regards,
> Jernej
>
> Jernej Skrabec (3):
>   mmc: sunxi: Set the IDMA DMA mask
>   mmc: sunxi: Build IDMA descriptors from mapped SG list
>   mmc: sunxi: Distinguish CRC and timeout errors
>
>  drivers/mmc/host/sunxi-mmc.c | 116 +++++++++++++++++++++++------------
>  1 file changed, 77 insertions(+), 39 deletions(-)
>
>
> base-commit: 299ac25f5af7cbba27d80e4eaa8f9c703c96b2dc
> --
> 2.43.0
>

The series applied for next, thanks!

Kind regards
Uffe
