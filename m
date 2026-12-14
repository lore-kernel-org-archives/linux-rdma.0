Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231020;
	b=ucUK1LV/KRPHjYJ4G9FgarAv/TRJBmoBreuXAZdUFCpXtbvhfMPhpoHcoJhfgb55Y/kp
	 30yP8s0Ps8/GSUo+qqDgIM7u6RYmfxoHEjmusTPrOo3V9YeKIq4qptDMni0BEbWRieL+4
	 o+VHhPqKPkcnZIo0I2ikiDkqTGlFTp/KG2Wiu7zpTxZJPn+iREr6Kg8GoTFxnWQ70vN1t
	 K8tfm/UCRQz6RqqjIsl7AjeloeSvCNgrYBTj2Ko76TQN54cxg+prPu3e2dtyfft7acrGq
	 wcGGCxofPeRnzNgRbz2qFsescvUfYosS3RuQ1fFlTI/LHlAzRuw2FBhPxLQ8CvRZZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231020;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=JTS/PVAeh9P1da1jXcsXn9EQeFWRVx23ZN0gtcyY3wyI5TyL0YF8SRELnzy2E8lFORbO
	 kIw9ZmrrwmJAtirUCOiT3EEqvlcpnW99omRTaxY7cOdIBUC4QVnLvWScQuw1bJbeM15GT
	 ISFIuAZX7/jgQ3yljsKV++yySpKBqhiMxYQWrav2OaRHrdixSTSGNrVEPcUVTlpEh6xLp
	 L4TsnpwaZrt+OScUlTVKnhA/3xzN5G0O4+psus4/rnl56XDSLL9DeTRoC8xVJIMCSeuXE
	 Y+xxGoMHQgSusLJcmiqvFKc6rp/yirbjRQLNRHqYWYHBS2ZTbTLmYoNH+rGjTJoiOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB80D606A31D;
	Mon, 14 Dec 2026 06:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB80D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B03D468BEB; Mon, 14 Dec 2026 07:50:16 +0100 (CET)
Date: Mon, 14 Dec 2026 07:50:16 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet-rdma: reject inline data on admin queues
Message-ID: <20261214065016.GE7653@lst.de>
References: <20261212032435.8982-1-bugs@stellman-greene.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212032435.8982-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
