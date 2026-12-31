Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700857;
	b=oLsnyu/icWCJt9dnX1u3kR8zd+bOzrtc03ZVnmTjSTblWwOX3VwLBF8AM20GfPZ4Fsfb
	 k9GYNXBuRQ/6TATO/I73tckEUw42ph/ZWcAJKqes7w+ap2/tAufn8owy7+LcVE+X1Lx4s
	 0yi8gF4+7iyegMKZXuSWjtuYTF4pUhSPNYZTa4g2PqrcHEfg8uFsGYWOpdkRovgT6yieJ
	 UhrenMDRhUJ3ubfTDiZtKWRld0msiaCn3/b9aZu25IBW9n8pb/1A3autPIDsKpUgQEl+G
	 drW6kQQcgerKeGaVzQtdtL81D9b//8F2PJ2nsidJeXtUbRblHi/7ghDNXQzOkrYip0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700857;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=UBNeP5+5riDOJe51ICgYd6UetA75wVORAEjpeExD17w=;
	b=W2bEj2QrPRVIiFBGYFCqEmJzXoUsesvwCPiTA9d5FGjJxUlk9XIwM3VU+hkIjCBgvPjz
	 hOIvW6nz9ABFTT7QnlB7JDVwJHilaeqwal/b//l+sOwa42cKV4h9juccO7QtagQegIRbv
	 4Qp2c1/DGjeC8Q5U69z70TYlVLIAIXFAXRfLO8r/7+pBambjq8Q1p81bIBV8W1w8mXZeO
	 s3Xj9lngrguIY2vdFZlnHZ5OnSJ2Nyzhaj7OiOfqaosqu7VWfHEjlKUji+4Syd9gfv8X8
	 hHALz0ZMZVMdCpoUCXeRKt/wAcEocrFhxLUT4TFpDP8jIDcA2KrOQE81439PkgBl4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RBXLISxE;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E53F5606A31F;
	Thu, 31 Dec 2026 07:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RBXLISxE
Received: from [10.26.7.43] (unknown [4.213.232.16])
	by linux.microsoft.com (Postfix) with ESMTPSA id AEAAE20B7167;
	Wed, 30 Dec 2026 23:07:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AEAAE20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798700851;
	bh=UBNeP5+5riDOJe51ICgYd6UetA75wVORAEjpeExD17w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RBXLISxE22n1sPnbKAn/geRCzaKpFHx8EGr/HROgOIGN69IphYIsXJXxuOVFoUzvw
	 WQLOCCNktwkUw8tVAhO4EiQ1OC1isGXZdF5u7rINAKzumx+4f5I35DrmO2AunSqKFU
	 fn65sppspt8mCg64jc1umc7rMpq7+0x9Gg2Mg73I=
Message-ID: <3b6d9cc2-1e44-4d2e-8616-477e4c6e435a@linux.microsoft.com>
Date: Thu, 31 Dec 2026 12:37:29 +0530
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device
 reset
To: Jakub Kicinski <kuba@kernel.org>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, kotaranov@microsoft.com, horms@kernel.org,
 ernis@linux.microsoft.com, gargaditya@linux.microsoft.com,
 mawasthi@linux.microsoft.com, kees+treewide@kernel.org,
 schakrabarti@linux.microsoft.com, leitao@debian.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
 <20261229172046.33bc4dbf@kernel.org>
Content-Language: en-US
From: Sahil Chandna <sahilchandna@linux.microsoft.com>
In-Reply-To: <20261229172046.33bc4dbf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-12-2026 06:50, Jakub Kicinski wrote:
> On Mon, 21 Dec 2026 03:26:15 -0600 Sahil Chandna wrote:
>> After device reset is issued due to TX drain timeout in
>> mana_dealloc_queues(), hardware channel (HWC) state is non-functional.
>> However, the driver continues to issue HWC commands (mana_disable_vport_rx,
>> mana_fence_rqs, mana_destroy_wq_obj) which will each wait for a
>> completion that never arrives.
> 
> Bots tell me this no longer applies (besides the first sashiko report
> looks legit at the surface). Please respin.
Thanks for checking, I am discussing the sashiko timeout specific
comment with hardware team, will send a v7 based on agreement on timeout.
