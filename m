Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572078;
	b=yHaBcTmBI6Al7XkgBCVoxNIj2vVhhoyP4afLdN72vTnTFo7VcE0H73+EcdDaTNBSwoRC
	 jbW1+cnkpgMqEQ72seXSujQ4zIL2O8Rl7Df82FKjYqXhCcEwLx0iCwF0ruIFOu/SlTWEX
	 3VpHcuA3vE7JPDZPFE4mr3ooBOcyJ8d3N+vwnsnYrhB8/IYvSsPEzbZJLWN2xD7mnp+Et
	 PqKjHFsvgHL3q6cyQpDPAFxWn/oJ9qoGR9WR5FuVE3JQ1m5ak2QBLZVcp7euyX/lrq3PO
	 nCoqeXeqvPFoQgygJoaxwCULH7GCYCrzWQps3i8HuwbgA3VMxzwLaRfw3a8UHg1TpgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
	b=NNCTCL3T6VzqDHRFNKCCfutc5gEyPmEcFyDUR7e9FZYjiWXzQ7AaklXH3fWlRtqsDUqA
	 vSqJeVjtN+N+8g7ElhjuSQx+vKjpJvO4K/3vieXDH1VrvGv8S1QkTVnk94kD3WXo0gQnt
	 N13sVyi/1lL7dAgK62NAM7/8NoWDXL1l3Rq0RffleZYydfM2gcHXauw8KNWUGn5n6J6Bq
	 Vt0l9wtgQxuseZiwjJlhK0M3RYQQFY/peAeGqmpKCP/iBHFxmgVnwBYRJFL/z640YxIaZ
	 3KysADH11e5i+iTXSvCl63V8ngKhRt/68mmfPCqkh2qyDYCncUfq++JyQPDygAWI0Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OBcU/4Xy";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9873606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9873606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OBcU/4Xy
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso8123265a91.0
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798572077; x=1799176877; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
        b=OBcU/4XyJMjvtjVNkcdmZ2wxw8DQOaaQc1K9UybekfkstW9EBZpM+N6NlKTHsjM9ik
         1g4dT/4K547rzAYq1zQt/o4/rbnOMqehzZHd7YopnM2CqW52Gxp8y3onny/MXhfRpSwJ
         DONkZwNJpcPoFsfukSBmL9zqLlpB1sPmp9dzCqsD7IyZGFCBQZqKoAkze9tLZcgPp5i8
         Cel6cMlzhmbXJx6YE4+8LG6/decVYy/DzqNBQ4kKq7b3eQCjpRtX+KE0jLsk//od/WW1
         +wTn4FXkDF/yXz1adHylPTEUzsQReCWMhoXu1klgpdds88W2ugr6AGEPD864ifInDU5m
         SyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572077; x=1799176877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70r2nDrAQSwxymOEDzi0iRZ0ANecjc9imD7EMgDJ5l4=;
        b=vGloUuptKCGiMCMz2BUz4qIb+Q0hovNvCLBYINElTppxxNT+bEDqjkzVN7Qd1SOu0R
         QpOySERMojS6oNl7dLzsN660V7IicV4VjHwdotgzm0eG4Fz3ThdoIevgVuZQDSBRMiyq
         H62XY0J9hG08MTa8AeiZ26dT3NDDSQqGv1ec7jlH2Y9YUuCe1zSK03dSM5BEncLAsXhk
         knAXG8cOhySowGu0EWVNnPFgaFnasWfQR9cmVhLGlUPz3AtwCdxWV7FG+yhzIZXGUHEA
         UtpUvVRzTza6GtxbXbzud9GFVDwgoyrXEYzbpTrICX7WBZbL7KdbXUFqrFAVwhm4iPUb
         75fQ==
X-Forwarded-Encrypted: i=1; AL+hErEj2bWOM3TFPkpMPHxOUhUDVO8idVXA8JITuV+SGZyzBJ2wsgL+1m0Auvck7z/fqwv7NyNIaBoBXxV5@vger.kernel.org
X-Gm-Message-State: AB4q+uFe5L6CKvX7ZDal3273DuecP9NsjWOksbPOwvL5IKLQPUSHlapq
	x6CTRJHrvJ9L2R+U4U3R2IySrVWzBfsbtHjhQPbmoG4UPJMqad7N5oHcaont2rRUxsD3JC4POjK
	aDk5KOzKEvl9wGp1nfe/QfBE3De7LbCIf+A==
X-Received: from pfbhm15.prod.google.com ([2002:a05:6a00:670f:b0:898:802d:e5fa])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr19242745a91.6.1798572076893;
 Tue, 29 Dec 2026 11:21:16 -0800 (PST)
Date: Tue, 29 Dec 2026 19:21:16 +0000
In-Reply-To: <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
 <20261217225428.2470806-3-rathodpriyank@google.com> <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
Message-ID: <20261229192116.148884-rathodpriyank@google.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
From: Priyank Rathod <rathodpriyank@google.com>
To: Jacob Moroni <jmoroni@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jake,

Makes sense -- I'll hold off on the pci_unreachable approach until
your idpf/irdma reset series lands, then revisit it on top of that
with a notification from the PCI driver rather than probing config
space in irdma. That also keeps the destroy paths clean and avoids
the dereg_mr page leak.

In the meantime, I'll send the atomic AH creation UAF fix and
patch 1/2 (making rf->reset and sc_dev.vchnl_up plain bools) as
standalone patches since both are independent of the rest.

Thanks,
Priyank
