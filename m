Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317983;
	b=U/krMzJEyS4RwKeSxU8oFcw3NYy1IxtAbZYvyVJ0Wc7u17MeiBp2GpZdH3aG6BA7fhHR
	 MdGbxbK9d92K4tOIjU94dB2dq/g1RBuNAbU1l/vB9z3v8s76dqVbV7SAqGyRjRn+X2EFD
	 JOv8NvmlKBs846ncEwxvyRQ12leEXN9Lviw6A9Uq4wjyTTcNLeEsgcqHBDgaoe7J4B7l+
	 NPwDVMU2khsRf8pTW8QwFBgzkEzyRG7XJEaFz2gHFm9bfqUCxThR1JlHhMbG9SeYpRHlg
	 RNQgmZKexl+grhnAZQT/OQwfRQK7zPHDo2myGahkFwQPsdphM0/2G0i/8MJ8xpq+Ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
	b=z2ImC+r2CykWB8wjadSmkpy/rCD0OAPe3RDhM0H5YymsmKswYoymLuUo+opzRUcDQ4v2
	 O+8d8TO0EdkDy4iZhJEWFLwMuKXXFhhj6P5uFawidZl7f+8/u2IWFGoeAMjZtlUYP6/wH
	 YRfDLBiAOaz8m4kTNaBsjH17Y0oSBjXZB+FyaKHDkijNllFaCCPyIFUmX+7chwNzCfAW3
	 pRtoA/yBrve5mHFOynEx68gjnbNd9zKL7U/0lk23uLlk4QHa+1e74KdKBhIgdvXDAmc0Y
	 xJRbfjcTaBYw8AWmUFh387NnaY2wMYHFiG9dAdQ6RV7bVq3DL++7lLe8qFnczFPpmXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWvaG7dv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0C7606A32E
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 06:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0C7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWvaG7dv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so1085687eec.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 22:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317982; x=1797922782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=ZWvaG7dvpFXR4hScsGYdJf2zL+9I+e1pr0qjMX3b1xGW5Zcyzz7++CuPBk4tI19p2z
         2qSVkIQPscdNmgoJe9dJ4QdQIQOLVovwgdOKbBxE1CdLD7YJLdlgTSujS86yszdW6gWY
         MK0p3XzRVwFsQpksXb3FpseOidNFEdsZHNcLzPscZFKEFdbwbyENpJAO1wXSTf82XVQf
         M6BDY/tcNuchjNJczaFmCo2fYVjtS5pUlGD8Y0tTg0Bwaip2lOjLLGnOO3l3p44tPJAu
         IC/95Pl+AWBRAe61JLVo5rV8T8pv4hLGVh7OjJ+lY2nfLbTXK72JcbFt/zs1WQx9E9Ow
         W0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317982; x=1797922782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=ukZM1ipZxhx0UzxL/4jIJG/O18fCPx9H+AySPN7YYI8eQ7b1yKQLoD9GpZZeOzz9Xm
         a/62pDai84MDUrvuzBg71xn+J1CTDSbl7lyixdRdZkNNZ4jwDZdazK01c8IK42ojFqRR
         azpbCpRcJmObkQcqABb/93cSuyL1oeWWsqHm+5fAgIWoOFvMtAibuLFWoGSk/bnXNiGB
         zO2Fu5QpdNN0oWSUZlfb4j3ZJamyd4NQplD70RpVVk/e8fvyxzz7xhmSAs9e1theLEIw
         hGzbcOqLYjpyzji5s2MKT7v7D697GeSbeosu48RsH7ZFG3BzspbiiCO1AbgK//Vns3N3
         o3aw==
X-Forwarded-Encrypted: i=1; AL+hErEx2zrOuik9M8fileX1Yr63Cmle9MVo+x+xh9KMa8SxUIF+CQuVBSr9AGP3D1Z/eTvs5UW/+MaR+zty7rpivA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgLTIdjo99Cu0EN7/RzneEu3KzntgNNUzbGA/VHzs5oFWNRbM+
	4kNSxtpEKgKlsMVTPiEWBhOKeqcyzsrBVjkCUKqcfl0pKRm9k9T/pYEm
X-Gm-Gg: AZFdTZd1RnW2BEb8aumVHFY8HMItwvu9sr9nIKhzj9EQwCxDElEXPm6+VUBK2G/oO0F
	uxkMXxTV3zkS0cu+SVIFxI7vavNLUGhmhLVOTiT1NsBeG4QVSVtupDqeL5V/SX+bvAox2lwXowO
	eQ2H7gHbyu5d2HrwXXHC6e21LE5ZDEkBl1E/CfrwkUzTQMpfEk81SqD+SOaUZvYyAH6FAboer8j
	OYsSt+HSjSbtW2TohpMBnVaeasx0zPrSBEaEW3SIQXhOX4rdREIxrxPx2pOH4jE21b9Uu2TbCfV
	H+AJGcxLruY3RIkkXjXuVFN8fkpBrg448CTu/XvRRbO0KKygOiXtl9DYZlIffoWm1PpY7nyWEoy
	yYLOHKNW9PtBiRJ1yFvtPY3yL5X+RhHWK+oE2z/Cty8ORqwK0zi7WJjpz8187VJLlzODBfUFlJa
	+2qAX99aPyrc5aUEWmT1LAYwRrlQYW15GUacEqDGgCYMZhIoQxM3qV1klaXB5Jj8cXtxvzd+wuq
	ckM40mAoTBy9zlRhIfzcnjOzStEWZh0tjs67Y2rjcTVc8TpI7Ia6xabTf8kxXbvyV+WbAd0sqEq
	Wiq+H8wWLAifw3tj9p/QjVQ9pJijFi8aoUZhSFDXbdnLxSiYPQ==
X-Received: by 2002:a05:7300:5410:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a4495421emr937820eec.9.1797317982255;
        Mon, 14 Dec 2026 22:59:42 -0800 (PST)
Received: from annie-ProLiant-DL380-Gen11.. ([119.204.109.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm2910682eec.8.2026.12.14.22.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:59:41 -0800 (PST)
From: Annie Kim <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Annie Kim <pulpannie@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio_blk: validate zone append sector from device
Date: Tue, 15 Dec 2026 15:59:35 +0900
Message-ID: <20261215065936.3243693-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123084701.2616027-1-pulpannie@gmail.com>
References: <20261123084701.2616027-1-pulpannie@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Michael,

Gentle ping on this patch. It still applies cleanly to current mainline.

Please let me know if anything else is needed from my side.

Thanks,
Hyokyung
