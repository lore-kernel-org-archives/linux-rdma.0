Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389277;
	b=vWB8WodUDOBpeFRjWBjl4VVkhdD/FUeAki4Y5WXh+QU9AkPruCEs6t0nFnJ40GAD/k9x
	 8s/TC5QDY33IvdH8HvGyWUNle/3Zj4gpVMl5HtcF/aovH9XGLF8iSbvXteuW/zlyxNdxg
	 Km+z+zwjHQUWW9faHCkWsytVjkSmEVj3p80FOZDDJyRUNo0lugwkBbS+LK/nHUCrYPSfg
	 IFNbYpH0kUBoywMPeOl7XTl95KBKZSjdmgEzTUFE1ckhmVBhQsf0hxiUALi5yxYR4VhH3
	 FfnaZI96UHL86t6FJnMgW5x1PcerdBhYoFtzRE7g+1/CIwI1EVy+xfXgwT4uWi19iYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
	b=EZHhknWRA9Rekip9Uvtapb84C2VMAQKKwzPel+ILbK/5zuLQFfYclvZ9vHV3+r3NTP8T
	 G68qVhT1k0kWry5MMuyLPO7r5RnJ5XWhSoBOViX+wCNLeC8naPLh/Q+7l7EBfIWeXjy7D
	 SZwYuWU36bS7E0vZ1lTOTwfrZMlEVgyuXspZBOBF5yfSSCnP5a9TAivG2HnuCa08eC/Ck
	 B2jkpxBR38mqfmf7beqAs/tmtB3S8/NEAM5C/3/Ogib71Ep7Ojc/c+ObK4N09TAYqTRwq
	 b8yjce1GfFPdBYs0Tdi5fz4h0NN4TlAMYjOUPqPhwQONG1DWsa7O8OmK0K1tt+Y+4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD53606A332
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD53606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso1113708eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=Ir3UlkEfUld+ZY8zxlPG2rBAI/GHT57IHc2ZDTzlM+QfSG9vnqaSIU2UxVrG9IijJE
         mgc1iqjH5gMjXMD2jAbEZtdaiFzfUPJDX25DFE9x//63FcI3qSvySpkXz0qlNiUIQF0v
         ttIV0q/UJDvr7hWhrfby+WBbkf6zhR+QzdguyeJ8kDuUbNfAjG+iV5PxVYf9k5ziZxyh
         ccyFc2K8vh6YXj7HJHysuLDe+Hk0jb6r39QYfme9udFAFh0xy8FLhJh9GYQfKkONhPKb
         F7vdOVCv99OLEjJ1iu6mswe8JWjs1ZdIo4rQprALQxh+LlwmLHf5Fp6RVCK9lUXUKtjC
         BHmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=N4O8Q22nTDaCkE6nCcEf/c/a+wZ0xcT2HzjE34+muaQxeg9RhZiH1Y2wAUH5QORsQW
         B9Q+2E/ZcuFT8bS5kRV7l7CebPd5bwxOTpse+VDo8Pdmx0r94fNFkq0i8Zmi+WShxO90
         hDugCF7lJAGBWBmU7kkee/sfxf3GrVLMdhpSTGdtwaMOmMJtJqaQ4TPI7Gr5wQp686Y+
         a00TPhu06x3ZkAqZ/2NLC3JsWCelwnJV8t/SbM9yi5vtkRWIwx10GpFDxvbV8NwpV5hO
         bSzaNIH7Cbz0OQUm4yl7J50rM0gUr2QurpDJwntFKYPYFt68IrAIsd52kM2YPG2EDbME
         154A==
X-Forwarded-Encrypted: i=1; AL+hErF39WPCwMzUGo02KKROatKsAWd6Q2jm6F0NvytXHlkZTtd3KmWsXlsT539oCQ37nEI7X8oqE9pW5GQH@vger.kernel.org
X-Gm-Message-State: APuU4Z8vIHDGWIOc5JJegjxCwPUoY3B8o0yj2GptiJxOaupl2Tutv8H1
	iBsZGUvRDcQMe9duEiMwbjkrLp12SpNtE2zyxBQa2W76nyLf+Rjx2EFYVwV0A2cn+9g=
X-Gm-Gg: AZFdTZd0V3+Qms+//eeP1JRB2rqySpzZ4KOdAutWN8B+VZe0LZ+vwuC045vK6+VJTyN
	nyoRmyGKmYrq2ecUCnq7MBidzANTYWgJFo2q1I5NxpYYpY4t3vG+WYLhS4X/VJoNa/knVK/5qFc
	+XozSz8+f+zyVobBwDMD/+OC6olarUKcUQLXdqDYGsSsijgyISL8xEInC776EUmfSfBGKass1Gu
	eHRniGxrhS2utKHSiLWL73ur8J+wKwG0wS7Q2Xaxl2k5lyXm2JhB8xGShubPO3eRNolZ7mms4S4
	O+XA6LVWfW8Yh3JHqMGts9bHmCFmOHldDQadxecuoW3pxf6B3PkXq8Qa7L8JiCp71Gj+C6iXqe2
	Jeo0ConOjY98SooXjA0MU2Kbg73wdOaDaKVwdIKoB3djOKK0+gsuwK4hyZ31qAwvgsl1QqQkNmF
	ow2XOXQVTKIlPCHkcyruncto1wPCrc/+EKmhOER/f6bwch6aY/kJ1WbgUYZ/8ficnAypsDHARFG
	NvqykWbvd0Eg+zLVhx+RDa88SJIt4760HQJU6oCrgXCGxeV+jAqGTfKCm0pYHgQhOdtic/q78np
	Rrk=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
