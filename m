Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138349;
	b=m5YY9ZbgBlFsQ51/ggeTqnhxM34znxLs75mxYbzmML6rC3AoHMVLtv/b4UKQsvFgS1eR
	 ny7/KXCB5KnycuUo7Fwh8GukS/blAQVtsCfqtMwvXMqxTuoh8qKkrSYK6VkpFBH9FVWJ2
	 gDcSt3BSsUqKs8JN52x6HtZAVnMywr2SO3bQwe9HL91aieZHG+S+A9WEl4FOo9FgBEtUq
	 XLB7Y9Dv+7Bow11kFT+4agonjR6gZxWLxljkWP3HS02UtV4QRSrDvXxWa8pc0P/MzrXba
	 eI8mCEzNSHDo+V2ByQ73iqCaHXdzbk5qiaSU2tfJn4DLCmIE5srhy8Ux/wKZ8TIwpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138349;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:MIME-Version:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
	b=Glp8YDTcFIfmf6Ep8owPEQTGbEOya1N3XffVxVrglMIhVpLu2rcvHHyZBnEtyhxgw9/0
	 F6olFVVhZeU++eERoU1kj77LSdJHVcmxNiphnKD7VLiWpesfi+tgfq7+oWc1sDgqL7egS
	 ESNBZ+KcRShTXXgmB01elrPvw/SgwmiOFnOYzSZ/EDJhtVHbJHR/e6mXJPgi4SfjjlX1B
	 e8NExAbjYb3mDLx6BaL6jgkpZut5geGg3YKk10fZDM1dSW/2j8YyWiWZ4GAmXMhPF0cwP
	 G9wLqR0PbjsCsAbXmTZWdPnhjxY2FIdC0JEPZTguTq24SlPr9GvGmK9JRpU/PnJZ18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QyGzMLVL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FEE606A32C
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 15:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QyGzMLVL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
	b=QyGzMLVLa8CKJ5h4nW+UA5tm1H7d8RVLFE1HdnnmnZW57AtnJ22eastBtLApvlra4EAdR8
	i8b9f0Pa6pSuQ6QHmW05g3wIz90YbixEJAvbF2mPKvEywXe+7ZW8xaitQuvctAtxlEndtM
	5e+qvHlJkTUIFQNd6wg8ZoUeLeMH47M=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-phXNnl9sN4ODF3iEn146Ww-1; Tue, 1 Dec 2026 15:19:05 +0000
X-MC-Unique: phXNnl9sN4ODF3iEn146Ww-1
X-Mimecast-MFC-AGG-ID: phXNnl9sN4ODF3iEn146Ww_1796138344
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so10007538f8f.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138344; x=1796743144;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeaOYopVZP87LQqrAjR/Jkdx6EkuI52HsrO7qzwnOTM=;
        b=iKtRTjtiQxzXKpO0727DQ8lQtFsSHFKYHDE49PVMo95rGASaKyVnPvKhvEzJYm3AdY
         4r5TOl5Rq6wIlJ3/LWSE5nlMIWL6Zy1d4S4+NeTtOC9+pSjX8JQ71dOG47uLb2Kg2Ag2
         11GCXKjDngQDLclZnY659jL2D7schoMHcZmv3DErM96j8XlZi6HP1JfwenDWMaIZL+nR
         JFi4cJ+5rZx1Z1YGtroLm5qfLTFUXlvWW3R4klMZzJPe5fu+dhVCQQjtg5R0+fc1OKb7
         6zGqXG4ucs23EV/09ZVzaLK/Ubg9RwZIamFk6WTJ/k8SANuHtrBJVFgSspxiw41myhRe
         3frQ==
X-Forwarded-Encrypted: i=1; AL+hErE031b9s6bQFblRw8+3USu2HbCgT6RGR48DOn3uwP+cSgnEBXRpq3ehjD4Nowwl2ZyidfQGDz/WNlh+Ma8DdQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9gZYSIWHvNkWO3ZxM6OjO9BAlje3tQnUE/iYUwlzZaN62OfK9P
	fvJyaCEx4M6+rkXfpBdnrWY9k/CwDGJ6QDWwTlWE/gIIibYzH6K8RqTP6KT4yQX5/gkNF6jOWLm
	yuT78hhfkT5HUdfaxp4KzYBpdayOl1uM4eKZVIKLGOPLMHKmEL/ftqEDo26UNZZnpYami
X-Gm-Gg: AZFdTZc5Pc92IcdtXpdNHqTBSWk3TKWMVNwycpPaQHiyqEMNKWqN+R27sCf7IoNoj1m
	Jo9GDkeEKi3f5+wZs902FTQdPqKBBE2e7kv3LomLulT9+/Q12kLbuMfvq2FZkXMUQdW/VB4fnBF
	5/6t3FWLEct70NxxTah+cQAlyKPJlYFG4eu9lAb0R5j0VvXty8Zc98rmKtu4JnGWQJ1iyTSHB4V
	dqpycALLzWCnoLt3AMAiAt/gXNUiDNFcD9dJYvtfaMnWF9FWqRLnTVByvg7op7HZnsi4P8UIB6h
	raPOtm7lBjut5yuKSK7GkIJ/Dkw7TfLGLfuSaJNzrZunQUdYcY9kZLydxf+dRNG2REIrWPu8MkJ
	JbbYD8f9Qx05FmKhrly3kEDBRMMovvBH6ZwqyeikIjRrdvF9XEmkimqLU9A/jyI5vxTaaNMmoP0
	gkdhawjobV5U8h9v7DNQ0xcHAlxWyR4jaW
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4abb45c819bmr57199389f8f.36.1796138344143;
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4abb45c819bmr57199365f8f.36.1796138343813;
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 3/5] virtiofs: retry request submission from the
 worker on -ENOMEM
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-3-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-3-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.8827562194240627552.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CPpxF36R23ErQ3hQpzKV7jZ5Bz-cdI4-zsF5S2Qu5Yo_1796138344
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:51 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> virtio_fs_send_req() enqueues with GFP_ATOMIC, because it may be called
> with fc->chan->bg_lock held.  The sg arrays and, via
> copy_args_to_argbuf(), the bounce buffer are allocated with those flags,
> so under memory pressure a request can be failed with -ENOMEM even
> though nothing is wrong with it.  The buffer is as large as the request
> arguments, so this is not limited to tiny allocations:
> FUSE_REMOVEMAPPING, for example, can ask for just over 4 KiB, an order-1
> allocation out of the atomic reserves with no reclaim.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
