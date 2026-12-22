Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930805;
	b=OrCVZux9I3+8OxeRNJXtK1bEQ+GWtSNWmrtqTHkfswl90/cqnT3Yw7yFdXJI0n/NXchY
	 vOUgl8uZQ6o1Ol4kFWU6sGM1sIJoQ3zco+MoyK77TvVoNPN6nRi9yij2Zj/qyq/JtnaRv
	 f/oSYea2+2Dp/wldk81DA2lamEZXOIxywXfzb3kbxkHWe57C1jcB5Y5jj2lvT9Wtfpalc
	 vjK1vsj8+c9eyDWYGOP+rvCJcmhAXbXDt7cJQ/ast1xGKo7blT+//gK2EPNBEgxJGiYxm
	 by6a9OjBj17wAQyvhJ1cE1qL7XAuMP16hiW4GJF7NKV+v7h4dmgrMsgn63hvOOEMYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
	b=CQVJASDZsfhYNiIqNwdorV0R7glw1Y5lnFXB9xu0CBOncxgyGWRcHu8dDDcQ1MQDqW1k
	 qjpxEPC4LtQ1p56LH8rW34eQFgCvpadstVmA0qBZxTgu1M+iJMDELhhkcx3f69EGSlCsJ
	 1174RUkQ2dRP/q56zspvCacK8liqPbAgDbsj07LKkYDJv/znU/4ZfA38CHhcDXN98xAAB
	 nBvdZvHkmVrD5dzwaLnJwngPBsIykKDr0/dKkQKkp0gXCKv4wl0JN+8ZzIu3vSmbExAXs
	 guiGRMkZSArcCIx3w2/+V1vX/ccbGDlcODc8wdkiJpjStvlRfRPnfGPymzGx80isf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRzl67pn;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C050606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 09:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C050606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRzl67pn
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ace6fc242so41618eec.1
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 01:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930804; x=1798535604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
        b=PRzl67pn30kDppUhlM2FY7Lu2bXH9NCV4TsW1g9HJqgislTipZb7JFVzbyC4sBlcmF
         5qBipFiNbdSu2gdVN7B/LjvSGsJmwgjfciCtIAFeOdA/HNAXPyL98iGMcunUBskg3wyu
         NUhH7ktq1h0/K168lxhDmQX79GYVFkmQ8o4CitMUVkOlxOon1up40BqSP/piDFRqwlAJ
         8IZkPPC+je5locB6onn+ejW20IhzNsho7mZqvaPO8SaM8Ie+5LURm6aX2AFjHd6vEJNi
         rhdoGHfxmdaM4WB5+rowHoIpGJUypKvYbUkaLH2DvnPsKvASTbsSbdEtzxY5kUME9AHe
         IhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930804; x=1798535604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
        b=kzfCE7lQ33nE3ehdxyx8FOcjHFNNvhokTkdJNVmkW3ja1Q5iCNhIRJCp2sNpalh+Mv
         AafLx5Z8wsLIw8jqtiyOE/mYqQDjUgtUc8BhLh4fSaAfOFggMUyYDXv/aMLkNiB3cDkt
         6MSUjRVuK/aN1aMImFTBK8yHZqInQ5Yw5WZkap02fp11HyjcPLqGfeRhJuXcSCUAdbfx
         yyDgY3sblblXsap2iZs7wUs1P/1ygKfvFHXlRg5bD74JqTdueAz10n+2UXtCiqXdz/H2
         1vK2gRlUnsGNcFXvciAuSh/Vi0EwvzIvGq6mG0JZqFpBIIUfb83hGtMzo4YqzrT+U5HC
         g4IQ==
X-Forwarded-Encrypted: i=1; AL+hErGLs6paQbJ2kNL+Q+CaGYKa8ynMNOE4Gd/FwtOil8ng1FoK8vgoV1PIEWKw8n6QTXwJcQY8BQWPRAHh@vger.kernel.org
X-Gm-Message-State: AB4q+uF8hnfRX2BsWZUUw/xYRtYcnT5yIQrVYhWDgq/yhSqwlJn7fc3D
	wzZZIyWT+m6TVb4cB1OQA+R5ClXBnNVdX8E801q6hV7tu1OwVTpFX9pq
X-Gm-Gg: AZFdTZfRXEUGwOWqAyCikzLa8keO3nHeKb61pXQ3S7oSQRuDpWvmyzhoyqMPufoN3Ug
	cgSySla7xyBS0CA3NtzlKzhTVpFEwxdEEX0skgnQwZhuSFoTHd6+uZ23BVutu/j4cW4j6iygsmu
	zXNM/txigrewgZm83he5+3lr2v4qGOBVT55OqQgln4MEFJc6QhIWoUoxXkejPfltou2vPIPLj9N
	jvSagQbKUWwDwVkM6zqgfshQe3yVH/DA6zDsZbndYzVPQN43Djc7eGZVMZy6lkg4UF2W5piy2Az
	GIhyW0lqiXiaq86CvqkmuIfKwWrTFOB4Wxc3vAzOOmaN5UHCs96o3iJuo8tPH6Ay9tkNYx+fGvJ
	pk2z0VFXcdksgY3TnHcitykvmVI8m8BIkQI2p+O/5jKqpMDPeXW1wWdwfNPay0jRpVpDa8YBbK0
	0rVxA6ng8OH48iSyCDONJ9nmtdd5wWul2vOZ+1UzM+mbPSIbCCUxEo1T6AtQ6JIzmcEOny/d0nz
	5p2G5WueehZpNvQbPNmUrRs6k1LntNz9z5IZ4qcmUqtNhw0S1el2mSPfhcy3Cm32q861uG0kBvg
	RKB+M9tGtr7wLcXRmPJzN7JxxBhjVr41PPBmB178rvEpZovXFNS9RJ6cXpOCrzOOtMIijjTjEKQ
	qMg==
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr2276104eec.1.1797930803601;
        Tue, 22 Dec 2026 01:13:23 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm32196274eec.29.2026.12.22.01.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:13:23 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Tue, 22 Dec 2026 09:13:11 +0000
Message-ID: <20261222091311.3184508-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221091240.GE15982@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com> <20261217123922.GU32164@unreal> <20261221062547.894540-1-zhangjiayi1014@gmail.com> <20261221091240.GE15982@unreal>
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

On Mon, Dec 21, 2026 at 11:12:40AM +0200, Leon Romanovsky wrote:
> On Mon, Dec 21, 2026 at 06:25:47AM +0000, Jiayi Zhang wrote:
[...]
> > ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
> > warns and returns while QPs still use the CQ. So the patch cancels the
> > CQ work before the QPs are destroyed. If a helper in cq.c is preferred
> > over using cq->work in mad.c, a v2 can add one.
>
> Your AI got it wrong, MAD can't hit these WARN_ON_ONCE() in ib_free_cq().

With the current code it can't, because the QPs are destroyed before
ib_free_cq() is called. That sentence was about a different fix: calling
ib_free_cq() before destroy_mad_qp(), so that it stops the CQ work
first. Sorry, that was not clear.

As a test, ib_free_cq() was moved before destroy_mad_qp() in 7.4-rc6.
Deleting an rxe device then hits the usecnt check, because the MAD QP
still uses the CQ, and ib_free_cq() returns before it stops the work:

  atomic_read(&cq->usecnt)
  WARNING: drivers/infiniband/core/cq.c:325 at ib_free_cq
   ib_mad_port_close
   ib_mad_remove_device
   remove_client_context

That is why the patch leaves ib_free_cq() where it is and calls
cancel_work_sync() in ib_mad_port_close(). Is that fine, or should v2
add a helper for it in cq.c?

Thanks,
Jiayi
