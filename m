Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118511;
	b=2SoqfU+mbbof4pNAk4GIpPaF9WC4lRuH/2ds9PebKqlnJGqavp2G7LmJXs4441dWNZoi
	 NuXlhuhnXqnXLJDlCuWtND021sNjvOBR/usL9jQuGpa96jgAVOOfNInzay/wrXtRyWyUw
	 C5t7yp6S3jaTJKh135aUI9ahHPGwgPfeKtvHSxehNV9Imq6ChpaY071nghjPMGTjMhOQ2
	 T/sJhC7Wyp5ARL682hyNp4B/Zeok9W46rq6vMsFv7Zeh6E7f+VwcgeRRtKGoIvAcTNL5m
	 aLYR46nMUlii7ow8ML5g/4K0LbcKABm64YZSeodcIe2eotlTeIK+hazTqZAlHIXgkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118511;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Received:To:Subject:Message-Id:
	 In-Reply-To:Mime-Version:References:Content-Type:From:
	 X-Lms-Return-Path:X-Original-From:Content-Transfer-Encoding:
	 User-Agent;
	bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
	b=z+z/tT1yu8zrFxdMgInhWCALc51dx/FDDAgDY8CggQTzZ9wi4BpAp/G7vIdeR+tMF+QK
	 Sdm/KPb7HvgaJ53bJ81yLFyZZDuzuNyVtEUzE7kqVAz6+Ezp2RplILkcIXm/Ug5eDT0se
	 ol0PYHrcS/cX1jiGY0YjRwM+moX7VPXu7Kap34xeAF9ZAc5zZrxeqcFjgTP99izuGTIQQ
	 IWlpkexCVDYkHylezd+m0xZKoKZsihbkM8KHAvoZE36JfTdvqbBLYb6Zt7yaQNquuqQnu
	 s6mzULHzT1etzLgHForJGEQqQQ4jGV8fCwQ5WzXi5BPIX5vVjsAmX8BXUa/Tv1kFJsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=dAob9QZ3;
	arc=none smtp.remote-ip=209.127.231.28
Received: from va-2-28.ptr.blmpb.com (va-2-28.ptr.blmpb.com [209.127.231.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020D2606A33B
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 09:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 020D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=dAob9QZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796118507; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
 b=dAob9QZ3K3hylcr/IJOY7EEQYlkVB9Vxxrx2XnmBxsarbx0VEZdn9Xlw/DxCO+hvTcZ9rf
 8wOl04SbM4O/59f+300BfPU+lU7ul7V3BC7HwefOM2mOLs7Eadgn3lJuD0zjGg95NoOXDW
 oJ7ji+5hoA2rHZ/aQTjIF/MBX03YY8KrmpiWDkG0EqLTd+dwtTBfAxylzoHDvNzecCPwPs
 +Dq2SC2b5lrLTC+iPDoJBhJALq8tIJOF4XmmqNYWydw1/blArOdC3IlhhcCcRD/s8eUW3b
 ooXxHTLmgk9OHOzEJDxRCogTxxId7jiXJSvJd7habECF3+TMAJOJupKRyEAmhg==
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, 
	<linux-rdma@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 17:48:12 +0800
Received: from [127.0.0.1] ([183.193.56.176]) by smtp.feishu.cn with ESMTPS; Tue, 01 Dec 2026 17:48:21 +0800
To: "Andrew Lunn" <andrew@lunn.ch>
Subject: Re: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
Message-Id: <93241e3d-01c2-4472-a17b-f20cf4a185a6@yunsilicon.com>
In-Reply-To: <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145711.70868-2-tianx@yunsilicon.com> <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
Content-Type: text/plain; charset=UTF-8
From: "Xin Tian" <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b0e97e6+ffd10e+vger.kernel.org+tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird

On 11/29/2026 1:32 AM, Andrew Lunn wrote:
>> +static int __init xsc_init(void)
>> +{
>> +	int err;
>> +
>> +	err = pci_register_driver(&xsc_pci_driver);
>> +	if (err) {
>> +		pr_err("failed to register pci driver\n");
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static void __exit xsc_fini(void)
>> +{
>> +	pci_unregister_driver(&xsc_pci_driver);
>> +}
> module_pci_driver()
>
> 	Andrew

Will replace the hand-written init/exit with module_pci_driver().


Thanks,

Xin
