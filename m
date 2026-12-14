Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240553;
	b=fVxjazf1PjerobXLfGwPv59k5U8sz+6WDQVPM2I8k4MSdCc5JaZDtBWDA1GEhnnfoWTV
	 RwoKWBWDxisnZy5viBzUeOhlKt+iGTKUUocr0TIOoyeBCQ978q+kzgevKkPz3PZSzWgxZ
	 BlJtduw4M0niykdFp6kL/K5wIA89WNZPkJIP+EENTIOpnP1LPnZDuHHxH91r26tX9EHye
	 TgDgHJaCxpeTeCktdGhMewJC8tWxcmL7f1M2pnskZUsyjlKozlGY5jg8itSRPthWyyLHr
	 46cL6TIcMWXKmVXJbFU3MHCRbYdteEuIuSmUfH8yge6Re+dHyijUoqJevIyrNZAHfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UCl4Ii+167zu9Ol5kylo5XmG6BvQav6jM4EPV8iW1wQ=;
	b=kfLJORKUzsK3br5iXLH6qTTPdxTfUqkWnXSBumS1HEFGSB8ZBUiJ76/hrvvSXV80Z5ze
	 vbjUJgJUjTfZfDo3IV4343/wRu7PXMjHXX14ZSFVL/DigVU33W7FVch+y4NOP7XADIqLf
	 3YPhgW1YPkZiF1ovhsZVhah3+SMXRl/YP3TQw8R8ABUgAkjcpgmgDU5lW7k0rJXaJcvsC
	 f21N5DlGsXsLseqJ1rFI9us4zLMQWbVi1koTV4D8M8ux6lEN6n4VVmEza6vG05Tzm2nMW
	 Kl+FWS/GFEEG0nv9eaPGGqfz8iwHj0rOV660GCHc0OYdtwo7uJNwCPk6gHS5weVgkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TfUV4Sh1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E6F1606A31D
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 09:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TfUV4Sh1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D9FD1143D;
	Mon, 14 Dec 2026 01:29:09 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFB053F632;
	Mon, 14 Dec 2026 01:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797240552; bh=RorpCLkyI++yEaosByhHM332EjngTwibG2tHYdgnOSM=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=TfUV4Sh1s9E0CSwLa7B/RMyDX5xOk8xOngNI1fjgH/IjFWI3Ok3sRvh1whFjRGP8T
	 Q0qDSaNinjCaA0sTcT2Qn7w783lHDrK91XjULtsQQlqlM6rjchRM9DBCfyDtSJdksl
	 zW47AwZsuu5QALYIB162h+uxD6qchnpQ1wuOX+lg=
Message-ID: <39f4ff42-e420-4d2a-90de-ff7201a4c5dd@arm.com>
Date: Mon, 14 Dec 2026 10:29:10 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Allwinner T507 User Manual
To: Saam Shahrouzi <saam.shahrouzi@gmail.com>, linux-sunxi@lists.linux.dev
References: <CA+N6nH2bf8sMb7hn9iv0yuCw-FfcyyBbep4BHtC=hso4QkodgQ@mail.gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <CA+N6nH2bf8sMb7hn9iv0yuCw-FfcyyBbep4BHtC=hso4QkodgQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Saam,

On 12/13/26 11:29, Saam Shahrouzi wrote:
> hello all
> 
> does anyone have or know where to find the Allwinner T5 Series User
> Manual? the linux-sunxi download server appears to be down so any
> alternative (or even better, the copy itself) would be greatly
> appreciated.

https://github.com/DeciHD/allwinner_docs/tree/main/h616

Cheers,
Andre

> 
> thanks,
> saam

