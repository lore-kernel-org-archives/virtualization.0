Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278217;
	b=smhfjEoFR+snRVq/OTJMrrCvB1iEZcXzhg11n9Yo7wulBb3iWjcCCgFSs/SPOhRemX4T
	 ZaMXRaobIdTbEXiexAePrAZkoom5O5yDpj80HVecC6Cm5YNtceJbDcc0kGO6rPU7BpuOz
	 ex0aXnAp46VqrS6t2cbPLD9qWxn5m1mCk/BVlYZOkb4yd1umLi2NaC0L1/H8AW9qRw/Ic
	 EE40wYYOnRvDR+AwTxZFBWEEiXm8VSDx26AdcBCRiTxTto7tiXWB6vqN651Tjf0XwDq+7
	 0ZR16vmvGrAeAM2Hqi8HZHe6Krs9FHoisuLKlcEK71/HnHR3zpgWBigyh4aznUaKFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
	b=dxk10ybHce7C6uw3ceBKdeB4XqW0wUB3kp+gN69BfqeHAMOQG+C9G8eozfP49mCx7XC9
	 sTLk/2dPXEiCEzS7Dj4XS20VIp4bd58HEACPq/Zypf9HaodTEZyQzdjSOkTUoOByAIW/l
	 kseIRh+9wKDM/Rr716hllljyPZTygju6ltLDSUmqWFu4x/jmsrQCCRX4sQqXLis2sNspy
	 zCtdLzuG3a+9IILjWQUlk7qg7JcQeUly2nBRKgA1ZsJMEgq/DZc3b/70QM5YoaCK+dfTA
	 orWKhwvlrSU0qfaK/oYTlRQtZWLt2kcBFECi1u7CS3cucFyomH16QJdJLS0j2+FGQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5IIjO6F;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F56606A31F
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 09:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5IIjO6F
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1933744f8f.2
        for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 01:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278215; x=1798883015; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
        b=L5IIjO6FE5SE9PCeiUmgX5xTIMlZgsppgHEeB+36ZaQ1IBKMiAZ0HrI36kAkfciQb7
         TwrtfYt0d7wt6xsrLoDZMO65D3e7ECBRHKAHYWcEGF5qfozaBSEEtLqGGkZuYlKok3ys
         De16zTXmYRP7bdKR16l2OT5fQm5AEUaYaDPoo6SWLLTau0gXJbA5AXdcGgAC8QbnjoKr
         aYWv9wZXhjWLWtRUWlZ3JeYJKZcLB6fPyiy5dIhN+qFatXtMGP46Q+SZJUduyFdYPKJm
         fET3Er46iOyjGpMg410HbWNjn7iRaR5rvjEx9YY2xqh6CWRRntONeEwi6PaAQ1QcxZds
         Eqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278215; x=1798883015;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
        b=UMm/HmU633dXwm0SN98IlMs9a5Ebc9HxksfgxwrvxKgrhBhbNoJ0qIfGtu06yX+y7r
         fxqHG56ozkJ9E58VFYVEluAK5wshnxuuotKmBSMpJXD9zsrjXUc09WK/oM2KIR3gaYqA
         4dPpV1PJXZ95rzpEyzVNosdRFisR+Od8Ep5YTNs79cRr4dv5Rf9rHhnGM02W1lRm8dpf
         3kDD8iM1IlAp+gxVi2GTM6wXcboUavOnyHnpML+FfjHcMMpJWdgZ18foZYs5SaQEbWsq
         nJPOAfYDVfPt+BmQU1g6mTLdnvvN9IOgNqfpeRsYUr24BvH6PJu+u90Vx8Nms1YG7sZA
         AHqg==
X-Forwarded-Encrypted: i=1; AL+hErF5sLKQXwsVslg367sQ1qawZdtRsm3o9xJkdye0mxFloOqiNL2qHTDTcrRGiFtiFRunjUe44NjFBiznPs+Baw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFRCFQbX4OzatnPPkiedHWPvzIRQYrLvxE9IFs10Nmog5Kn34/8
	6PhXPajOuIq1N4gkKw855UeqqtBracyKQ0apQYvJBossRpVQl5xcQBgb
X-Gm-Gg: AZFdTZc0PuX4dRqHaDy4+Gn4qtOS598dNr34g2r2bZ1YkaNbiEs/Rw4LTrKwYvcgpGf
	SzpJU+RBeklsQuhoBIKrMSUppW7XXiLxpY+0RlUylsHmjLFQcWGw74zpt2qlFFJrUv3bvJlsP7p
	MeN5vdrmTJTXHx0MLeGt0HJjkRYwyO/9hv6hvfURws+xE26ZiGnVMEheWc6UE3MMUFl2APnYh4h
	gJ9W229JyS+lvYr2ErGuYjj6sr+z11c8dI0r5K5inin4ChaKbK8PjSBe4Tw0NBRSyrByTpKTVKx
	zouKd4vmSyB/OiEBswUOifJXfi3MbkP3NzPe40xCdUvJPw5+yR0q1CNFSMotSfSBKXr+8joS2H5
	bQukSzoyUVfcL3EsMUffzEb0NDn24l5ge997kBm+ywXjgahAaW73SxCLsrMahioA3iHMhvWsDRC
	zhFGtReoF34GFNj/CUKD6XzQkTR1UuywiuKxheyiqIxxghigk1H44zTdLL5vfZdJDRsgu+TmdEp
	JCBLv3pBEBaRrwI0IQAId0m33tTrxEQ+UC4HD0uoAAebFCX6eRPe1Y93LWJe7/UOkrJhdVeYpEo
	7Ci0B9NIuitJcoALnkufkSHGz3phd7IFXnT4LRIBmWycaJ6D86QMskg5
X-Received: by 2002:a05:6000:2083:b0:4f1:4658:d8bd with SMTP id ffacd0b85a97d-4f14658d9c9mr16206498f8f.11.1798278213008;
        Sat, 26 Dec 2026 01:43:33 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:4f1c:a611:9eb5:e47a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm22884321f8f.45.2026.12.26.01.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:43:32 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under its lock
Date: Sat, 26 Dec 2026 10:39:46 +0100
Message-ID: <20261226094329.1977541-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222153907.3967572-3-shshitrit@nvidia.com>
References: <20261222153907.3967572-1-shshitrit@nvidia.com> <20261222153907.3967572-3-shshitrit@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Shahar,

I've taken a look at this patch series and after careful analysis, the
locking and handling of admin_vq.info seem correct.

I have only one observation: virtqueue_detach_unused_buf() is now
called with admin_vq.lock, but other functions like virtqueue_reset()
and virtqueue_resize() reach it through virtqueue_disable_and_recycle()
without admin_vq.lock.

That is fine for now as these functions are not applicable to the admin
virtqueue. However, it's worth keeping in mind if someone later wants
to add admin virtqueue reset or resize support (e.g. for live migration
or error recovery), especially as virtqueue reset and resize require
synchronization with other virtqueue operations themselves.

I'll leave it up to you whether this should be left in form of a short
comment or some other documentation.

Regards,
Stjepan
