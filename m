Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906546;
	b=khgWK+DfsXumVZAY57JtBIYo9I3GOzlCJBKcjUTlqOanxWMsxIU3Wg4qVT94tZufz1cq
	 5YfIkQN3We1rYgT5koM0MX5ENlqUtQZem1FODEtnelb6qqr8qDBo0V49H4ugg8LD6ZyzT
	 FNNteS7Q9mMF6Io780zUSzw63JkhFNCiA3G+VdAKnmE8Jl6eBC/7pdR+qbxS/q4l3NbtZ
	 5ax26sSmYKWvMaIun+48hqfnHrSVWz5jSdge/h+R/c1mQn8HF1pPRW7q9qZ6osE/OiBJW
	 Lr/c/E7/CZk7eZbm93EtWFcayQM/aMFKMCeM/u4Su125oFsjyqvtWroEYdF2S6DqZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906546;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sGuziaGjcXEZbsbsTHEB1GK4A0+zgPOt6tqTXak7H+Q=;
	b=efJykmyxFLHF6Kr4AGgOHhMWXmc+uvmJRp6cC1rAIq+qxx3Vnmfb5EHTHLn8PyUPqJ4W
	 Iddt+7COnIz60w5lk558Ojtx+N75F9153RxQRsYa5iko6yssKDFMetA3zIq2gdvmCAP62
	 la9v4akBawpqyKIqSEa+dwdVBjvRnnFblmsHD6yO8jCWKh2ZP/T19SiqgkltJnhLBrpG+
	 m0M99+QYPyi0KZl2ZkZP1MhlDZeDhR49Bep+cO2cibDh0CSNY70KJsrS2gEoGGb54pew4
	 F1uJfyT5/+5WYJg0yBgTUiUEa+yJN7wcsKImePB7UgUGNZDE9O1myQ3gKX7a9+JfRzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGIusTFJ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26017606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGIusTFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=sGuziaGjcXEZbsbsTHEB1GK4A0+zgPOt6tqTXak7H+Q=;
	b=RGIusTFJeZurwwFuSOpwEkRbqbZygdbY//bWZ5XTuBl5dczGQNhm1ufY+v/+5h
	YOBLb+btdB3C76iYymcGSSN+WKeZSFoDtbKbp10Njk5NUJ22eMPsWa0ebYSxgZaR
	DFvd8o5j3TfsLMtfc+iAVoW/QGmSSpZuGsP1OJhXY2NlQ=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3PzqfIjlrkndcTQ--.39808S2;
	Sun, 03 Jan 2027 00:15:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: leon@kernel.org
Cc: abhijit.gangurde@amd.com,
	allen.hubbe@amd.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/ionic: Reject polling of user CQs
Date: Sat,  2 Jan 2027 16:15:27 +0000
Message-Id: <20261231052805.f90ab2bf93dd480d@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230132228.GK20225@unreal>
References: <20261229113145.3637415-2-shawnq1@163.com> <20261230132228.GK20225@unreal>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3PzqfIjlrkndcTQ--.39808S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUe_MaDUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwDZ52s5IqCHeAAA3e

I rechecked the userspace command path. The legacy
IB_USER_VERBS_CMD_POLL_CQ handler is not enabled in the default uverbs
command mask, so I have not established a userspace path from that command
to ionic_poll_cq() for a user CQ. The KUnit test calls the provider callback
with a synthetic CQ state; it does not prove userspace reachability.

I withdraw the user-reachability claim and the patch. I should not have
presented the synthetic callback test as evidence that userspace can trigger
the path.

Thanks,
Shawn

