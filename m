Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758079;
	b=JV4wcEriMTkD7TIt4HZFjiuzXFeNEsh9cctM9KHtLsd5H02Z7cufVoKiWfSrYQiP4pkL
	 GpR0/upbjj6nbJkyh/3HHzseP7WaGzWVNDipjvYe7KCh6PLPe6MRN6nexBPCs3biw2mql
	 YbMS81UF2z+oHWbDwzTMHZUoynhTKeWWVUwmLwhrk9ifBUnCz8o3XVsuW2kmCjAocm6nc
	 cKGybiEO7NXvmMFbtCrH5c9wcRdNwbIHh3AiKDIG0A2hh4Q0RzWELIp+Je8UG2LyqtVqC
	 HxyXNAcNOX2Z927HK9pKYgJQ14IDwTte3t8DlXnB6d5/6d8SOqP9fYUn74qoKn2qMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
	b=WkwT+3RTI/5mgZTQWKAZoJpy995VBsVza6wZpXSe8XFOsTQhgMFpV/F9oWRo8UrX+ZwI
	 xBxIy4m5LaL+lR75YUC5Ehta4leh9Va1O9zToUU4NqfatuSp6e5zv+q3YxxufkGM8xpMc
	 g/e9QteJ28xhU8hZo708X106rL6hOmN7C219YLJxPNPfiGyo7xcvjTn07cnKBxUiCuIVv
	 3fH/vUU1etGBRhHcN+W8vUH2dhff6r0OnWOJNW1yPViPx8Bksw85szPr7s1kJrbKyMTVe
	 9JrsujWXpO3/q8IP7MKuUwfL6jP6f+582HtK3CovhGJncagxhImLiyhH3wOxvrX7rbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="k1G+d1/M";
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A599C606A330
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 19:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A599C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k1G+d1/M
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d846fd50aso3448811cf.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 11:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796758078; x=1797362878; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=k1G+d1/MkBAKiNdQRECVeJxZX571DUZmRTGCMAF3LA4QU70VQ+Ptln6iaEBk3i5UyM
         MhA1apF/dJF/HtNTwwP9YCkDn5/c/bhmMVyYNuHobALZFILyTI3Rc/DMazf+j+liAjel
         HJ30ZPeKRFbmJXzN0jRz1gvGOu4vmolaHn1oXYntgmNvNjdOzHdQPuRudEYG7lXT8dXw
         SYZDjqUk4MW+2ZEGUlIvtwS/L0fI9HYBtYR9n9bWQtDQ6JvRL2N9a2Oj4HJ79b3qg7nE
         aGO/yQEN4lGgdC5LMt9f9ryKs8NWMt4L/YOf/KRmpwJS6C8XrF0HqmrOrs23mTH6xeAm
         VpWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758078; x=1797362878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=jfn63JZ9d1dgFKjE0edxFjsDTEvgogF9Lf+LXKwGVBThtw/VZoPgaFw0Nf94hcqffA
         kHcKUuCGZZNyKaO6X2XyHB9majc/vqbYpNnOac9ngo9LOnleh0v48ct2PmhuP2t8nIQX
         pb19APhLFZjRpSOURmbaRZg+rryM8lxubRs8ofOgBwR2RKYw3KdDRpTyivGxbREZ9efJ
         PqBslG3dUY8wkgefdJ8cU+U5TpX1Js2XqmGQtNwVMsZ9X+JhCG7hqitOmEWCJzsU8qf/
         b6VlijPWiiZGbTPbXzkpHxKX+Z01bVANpwOYf6dMP8uRaj23W+9Nsor8p/XVabU5PXqo
         I0fQ==
X-Forwarded-Encrypted: i=1; AL+hErH7g3wh2eiqO038whiAYxfeQnGlAyZIecxFhnIqdxTnqbsyZ2x098QZHmmgKNE9AkoFaLJmYPRM+ZZA@vger.kernel.org
X-Gm-Message-State: APuU4Z/QN+7QwNh/Xe5Y/o61CPnnXLrKss+8MFfeWk2giF3tHAAzOKsw
	vxgjJmy2B4GZL9MesGM+AowWOfu3qkH6rgOtU3jJYT+m9vsMs1upSavD3K7j5Txdvu3QuFrI5n1
	TIDakk43hIQ==
X-Received: from qtbl1-n1.prod.google.com ([2002:a05:622b:81:10b0:53c:eb57:5678])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:114f:b0:535:a5f7:d588
 with SMTP id d75a77b69052e-55e7da918eemr735601cf.66.1796758077446; Tue, 08
 Dec 2026 11:27:57 -0800 (PST)
Date: Tue, 08 Dec 2026 14:27:56 -0500
In-Reply-To: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208144734.GA1087364@shredder> <20261208151932.2667279-1-tmenninger@everpuredata.com>
Message-ID: <willemb.22d3f02dc0ed1@google.com>
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
From: Willem de Bruijn <willemb@google.com>
To: Tim Menninger <tmenninger@everpuredata.com>, idosch@nvidia.com
Cc: leon@kernel.org, jgg@ziepe.ca, bharat@chelsio.com, dsahern@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, shuah@kernel.org, slingappa@everpuredata.com, 
	rpatil@everpuredata.com, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Tim Menninger wrote:
> Hi Ido,
> 
> > I have a patchset that solves related problems with nexthop objects and
> > it can solve this problem as a follow-up. My preference would be for you
> > to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> > prefer to wait - while I solve these problems in net-next (these aren't
> > regressions, always broken).
> 
> That sounds good. I'll drop this patch and the selftest, and send v3
> with only the RDMA patch, pointing at this message for the IPv6 part.
> The selftest in 2/3 is yours to take if it's useful for the follow-up.

And please clearly include the target tree on that series
