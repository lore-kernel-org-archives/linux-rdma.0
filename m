Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480926;
	b=zIq4x1xJqhyoMpYEbX/Hrhurho/PN+Uijv3GQx5xo7qMzg6fXHrs+5VjkafSp1uAZnV0
	 1YbH4NsN/FVXNgzqVTDKT19NqNXhZS2dxvGk+Nl1x5UlP1fbxMSyvbhiuSBfsJ1oMcfnz
	 Wsfcdy6cCEys+vGIY0PMFaWWQpAVXGCmW/99PAfTnEqbN2VIxb9dE3gkuWEWAKWQKFM+X
	 68mYXBMz1uu8OqEjL6VPfpEiujRiQGsF6S1aqkpZ6gOc/LBX+PTfa3u6EoHbNgKNhcHVX
	 Y8d867Zsjhaz8BHkDauICcFqmKezeW0Ttgr1pfbhGj/VMMrwrDY3k+fTOWzlxK/cP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480926;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=h+++3QUdBMvq5pCOidABh7pw+V8hYjnxLL4B+9lrwr8=;
	b=YP6WqB7eoYVOTxKaHrepKC7zbasYnEGdST+SKeSOV7kmiO23Nn/+vaaEhoevXtrZpnZw
	 4cd6XO9C2SJSHuF/CnJmioWFBsnKse6PfNKmYsz7ZTDU0cDrLaAHqbU+xbKdeB40pn4r3
	 AoQwSRO+w1gaJJeggLo8LKrrRNFaSLX1qL9HzdXbVs8raLFvyyCRDy+HcdYlePRZmotu1
	 JzPyc+0OuAqSEEwWgEJvtaR3cPZ7NVYXLajrJ5q/hhtr/cX9Dc6zEJ0qxR5pnfahIxVWG
	 BaK6q6QsMcQ/xj+ez2FQiN6pNCK1rXVI46mGIJkaOB3bYvm/McA5Y+zZ/wXfBbnHx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o2H6cUoJ;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E297606A33B;
	Thu, 17 Dec 2026 04:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E297606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o2H6cUoJ
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8822D20B716C;
	Wed, 16 Dec 2026 20:15:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8822D20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797480925;
	bh=h+++3QUdBMvq5pCOidABh7pw+V8hYjnxLL4B+9lrwr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o2H6cUoJ+5dZ97BLT2HZZqaSSpyi3Ho/ubpsMus27/Fa4JYv2emRWCPpKJfWaIFrd
	 sg0ZCloLcSWuVGUHyD0+jlDCW2+fnQW6fhmsQuVcac8B8VeBH4NQnBcppwGHFTfYkX
	 YCdLUw7NXOlv+3ZKzXYqGxiQH/KLJ1dHVxFeco0Q=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: Re: [PATCH net-next v16 2/4] net: mana: give each HWC message slot its own completion state
Date: Thu, 17 Dec 2026 04:15:13 +0000
Message-ID: <hwc-v16-sashiko-reply.e9f756a59a4d122febe8e801c2e5a622.p2@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179741781812.3136.15732745135362133713@kernel.org>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.2@linux.microsoft.com> <179741781812.3136.15732745135362133713@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.

> This change is described as preparation for concurrent requests. Does it
> also fix a use-after-free write that current single-request users can hit
> today?

Moving per-slot completion state and caller-buffer withdrawal under
inflight_msg_res.lock does close that timeout/IRQ race as part of making
per-slot lifetimes safe for concurrent requests. We are keeping this
commit as part of the net-next preparation series rather than splitting
out a separate net backport. In v17, we also clarify the commit message
to distinguish timeout handling (which still accepts a racing reply)
from post failure (which withdraws the caller buffer and returns the
transmit error).

Regards,
Wei
