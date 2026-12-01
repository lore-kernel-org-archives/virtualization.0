Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138346;
	b=vwpuzPtxqI8Z+FOfG4S34ClNqQRAofzIsp4Qu5WQVzJfKsEItY8AKEfRN6l8CmEXe+xZ
	 Ah8lRf7OBG+1JITwpT9oC0dl0ykbBCU7s5hxl+796Vp28BaiNCyDHtRq74fmzOkrkG54v
	 NDQIZrvkH/jZuNHJkwdg5rvuPcoe/NMWWnSNYzDrdmsF+zBEK6y9kKzoTS+Cr0xeaxUue
	 48ne6euw3q+7mittsF44F4k2IeW7CZbuUkl9VpMJf9BKXlBH1KKhBVwdvfMy3cAchSrLr
	 U5FGlqZUWcJmYDJIf971ir8C8Lt0pV9jwMP4Ot0dMkKf3oRm9r87IA2AXh7fT+lTNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138346;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:MIME-Version:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
	b=sIrpQannyfDwARVikFREuGWD6sJIPgQNLPeLYIcZQvGQbHobtEb8KbClQhko7LClLAnh
	 5YBnYIRnKZN/j5//V9g9fUWvMKt3O9JZO7LZ0+1PrbPqsEJfNbJe2Hxe2lyb0d0iR12q3
	 qXlZpbZDwwIgMW1+lKkpwGBg8ybbeslAYccDl5sVFaKhPZ94ZaPsnLXeJFgP0GInXIsZl
	 qFfdmILWJSho1CYCBa1vZjY/JijNV0038/i5zWL/zE5ojG3I3K2MBU1hePXoBmyqpQxXb
	 PQ/6FlhbViMJOVLbRrjfc3sV/0nPy8XLyfz4YBe5vHBR7Xksocnn7WPOxixcZNuVqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b5MWBoLn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC63606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 15:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b5MWBoLn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
	b=b5MWBoLnS2PiBNl2S5TamEQ/qD/iFwVruyiLpQamGRt08yaTdfJe59+vsaxzkQ2ZVEbpUQ
	mPu1MV7CaXqYoLGR+CxlJQl367L2vasJqrVuhgpaQN2+6yck1Zg4MRK1HNwhbbZNq8NJLL
	uzY5dNQl9d3BFlLbjcNv0W6osqpz/ug=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-283-RBToLsuoMfGL8llzxhuIMg-1; Tue, 1 Dec 2026 15:19:03 +0000
X-MC-Unique: RBToLsuoMfGL8llzxhuIMg-1
X-Mimecast-MFC-AGG-ID: RBToLsuoMfGL8llzxhuIMg_1796138342
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso106323785e9.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 07:19:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138342; x=1796743142;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
        b=h/jJ223cp7kQRhR2tJMqwqgh2tS+CdP/h4enCLXs5RRGCtol1cVvxwzJ8CSIwZKcmc
         qPZhQR3+Dl8CUmb/fa7Uo6z3XaDxZKRDvZ1X+HuoHj/QrVC/YgzINMbIbZTFZ6jvizu7
         JGZANMvI5X1ordhqkyvMSg6YEpvzEokqcH24DYRwjYqRfm3pY6TaBGMPL3GOMlcvHVJ1
         zowWirH9Z57wXzW1/g3sA8IDzU9sdRkB0pesq0PXs7FpCBiyeXgWHT2FIOeP1er8x4yx
         LB6aRio9rTm0UgDFloM5U2OE5Ju6wDKYWEPbky4VyHoVGec01af/0W+lM9DE7c2hCBRd
         +axg==
X-Forwarded-Encrypted: i=1; AL+hErGWp/GOzQ7mvYS1lgmWj8OF59nqXmHCJiSlsYMuR5bmeIArucktds9kO0oqUCBczDNjKEeFLnToU9CzCz/l0g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8EdEHjVDxRcYXaQm4jEox3G7JDnqTld3jsDUWRHt1bQpRlqv7x
	MR62bKlLzuQ7BJZvCtd0Fh7jOCO0vUozJ7cgMIckWoCu9pmS7AAQt2lLOIgR56Rkb9wTzP+ri3A
	qw8actKrjLp8L5xt8ferCr1rK7KThnbwFW6zLy66B7CQacse/eEb6EV+ly5tj76Tnda0fHGBc1R
	Lt3ps=
X-Gm-Gg: AZFdTZfwI0wbM/cKAY6jM7TOzs+p2hMON4CBlOSPk/YWdQiHN7sKENCQNN4Io5vZWfj
	ezSgtaFYaBzJZWii9mMAJtgk0fw+vIGsWtdvbFUO7j/+Bd1WzyzgF+TP18g+uzdsjNxGCDcCcPR
	nR9XWgl3bk4RdM9wpP8NN96t58BYrJe4m/nsAwU6XefziPmzdWj6RX+jUgVzKlHNRbM8YFcl+NH
	BNOyubmyZk+o+cDSRHQN2+GNKScEt8H641CBLjeQzBp0MK3gIeHhyG5ySdhcpG5mh8dMvNOjsEA
	WzPeR/BwkEW+gE/mkl5R4ep1p2Hn9POAcFcVdWO07PjjRJ15MHhCaGxlXQSOA37WOXo+LPk8zZf
	GVYNsCpOOc38tMlaCDBBh2dgf8B8UbnyOtsPNJjFzGJeoME+kZzitlI5Xa2Di+mzHj658Xw/gG1
	0cJnA6fy2XWwRfMT9r/1N3PksgmeqwtlPZ
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr927617195e9.11.1796138341809;
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr927616545e9.11.1796138341358;
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 1/5] virtiofs: fix DAX range leak on unmount
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-1-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833794.1067704.3727736282105295395.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: c_CYPRXGU1gbJhX-ywjYIeC1-GjyWdHR7jHhjvz7OqQ_1796138342
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:49 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
> so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
> for every remaining inode.  The DAX ranges owned by those inodes stay on
> fc->vdax->busy_ranges instead of being returned to the free pool, and
> fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
> connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
> warns about it: fuse_free_inode() kfree()s fi->vdax without checking
> that the interval tree is empty.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
