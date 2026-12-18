Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554093;
	b=h5+ismBAYAMIM128QioQkMM3sCK9b8mqGHATAA1+pnuLbFCEBUjYU1z3qPl2qACsXv/L
	 kNCBj1/EIaqxiNZ4wRXnO8b8R3AKmfOJxYBK7cKGqMtA+0NEnb1FVjrDIK9v6j/pJuLtT
	 4ETbF4Qdn4osg30GTzYzRSQivKjWPO2OTRijbQsENNt5/RrsTGzCPSkI4H4qgddMcvnih
	 DdKRVrS/e5ShGJNt3abUXOVnEEUJrscLrxz6ouAjNbfWcQAOrRZRfgSfjxAhzuV+fVDF4
	 K3afhW5eWW2Mdxkqx9gf249i0vl2UPXkF8khCluhV4P44+9XfwRW0TioabGc79UXGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
	b=oul6x36MSIb6GX5sn5l68e/aMScBs2h57/6QpoRF6GKyiX1zQSzaCtDzF2RtO7rrn2rW
	 51QPkd21+ZJ9LivHRyrN6GVUWcm1OR1NxusSH/CM4vIj2Z8IKRj3wkZVA1oUIMLSW8cPY
	 Kn/6wmkRqywoayuPhti2WVnPvNa7pVpFVj1/cYNEabGLmeBJNJhZbPIuY1bBZg4hOmYbM
	 R/S3cK7rZPhM1sBJLBnxj/fT/LjmfT7ly3VlziPfnP2eQLqgnEHvh18ACBAg43fTtaKHX
	 QJ4J63AMUYi9SC21eyoEoMdSSeBtSTiJLQGeJ61uOGMwHPACJ+pdGpnYYPj8lHMQlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fohBDO9E;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB40E606A323
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 00:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB40E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fohBDO9E
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923f3cc84f5so8900896d6.2
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554092; x=1798158892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=fohBDO9EQ2P302VKtVMKptjmHmAgs75kV29rUQLIpgZMmr/iaccciPfFpLXcLQ6X6k
         g2TVkJgOnxhIE4ohRKx1cIM73xOnOpu0Em3EF4a37gYH79IpI7YB3fu0/3iQTb625vAJ
         btIBvGRcVGdjgnrEEGirK7IIOCnKRTLBvlEtjOwuiMCCk7fy2/cPvy8K/WJ8TY4Rc+xq
         XW4F0urUz0JsRfyPQrCaQDDrhU58vVHHyUtmBDNE5xMJ2xNooquyzr1+Rz5Ql/4qSldm
         vJvc0BUgdm6V1vnAKEwbVr9I6ZRb9dVnhrXqyvLUFqis+jgmrNL8BYRTZHJvgc2hppne
         HgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554092; x=1798158892;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=sAZHl+agN3eY0bnUr6nuSXxQtFfKTSA4t5TddRfMP9W6PFatfc17MyOilZfCAfBDsw
         b42/EkkM0DFXN0o8H4+wKgtH3WeFbe16y5aoF0CuOY7VbEp40fdquHF/epIAycU3ILJC
         pE7czrN85O+uAczJXkoNCRgydiRJfaK1aJhl1XKlchUD4tI0rOcV63uuiArHjz0X++hi
         Xut5rAaVe93LdBVP3BGFkC9R2bqmUOiV7Rq2zRtRHxy8C99/Hmp+5N+gdKSoydV3XCbx
         SFMk0j+McCjLAE6K7REzNqKGsZCq+K1TJc0TkqtttHTMLeyvlWtG2BTCbW2fVvQ5SdmL
         XhpA==
X-Forwarded-Encrypted: i=1; AL+hErHWVkn5AypCc2OUrHxXtIVlascUCbW/60KWTVk6JZqzWEm7ykW1sy344KB9zrJ/IRHQxAURokh8eyHxWAqKaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH53u+6ztOGlXVlYD+k8YpFZQx6mgJWn8FD8s2qD44llwVvnRjC
	YKbTSF/B6+vjgCiRbZ8aWh2lCtvA1hsopaskbzwWuxFK7+iYcVkntTo8
X-Gm-Gg: AZFdTZf+Q+QIuNw6lnbnqkiLpCzTDqVBD+LUDuUXID2wGom2u6M3bZAevB6lmWrS9/C
	WR2eQTPpzW7/1hHeXZJIA9Hnh3dNi/a2lHefQag057Ji1APcBl2QUmi++bTt3yHd17lG+tT0kSW
	iGjHs4fSa+wbjG8cfVTgQvNVuYmBeyzotcJNHFz1DuZAgykFM46s9/aDFiK/WwjnAYS9UBDbHZ6
	lOnr2jOncE++xLD6HQFLeZ0ZNTcEvv+goPEwbmZ85ZzVe8GjrVLdZmQxAoVZ5AhMuh8Ijlz4rQA
	o8asN53H/lt4S9kEwauqIBBGqXFdUwbNkB9JVf1jycmKyqbBl0pysYC7NaimW5PO3Ea/79f0z2Q
	8UsXv3hZusSBVDYdXjN94sLuMhtkZX+qmzTkpTah7ta2oOUMVPLMl5p8itJ33EuomJKONcGo7j8
	aTEN5zX+mQ9Lwd9pOlTE4NhKZCiLIVD25QlPSsg6d3GrFLu+4CXmDPiDEIbAF943cF/LzAvA0NH
	vT2iPjf1v3efa+lzlwCiNBSrBGhyPZUXGJMH4QOSr4sLYAMswuepP4vc/tOob+99qZyLRXdJg+B
	a6rU7Dhkou/6OKL3hDH86PZ1ZHAH8/NEptqZTsN6z9IRAEDzAQdH7K68mO51KDxYAF2FkNhNMJk
	OO68FkR4tXsvtq6RUzZ07W5xIhweADCsyd8Z8tt5dQSwOXiY=
X-Received: by 2002:a05:6214:5f05:b0:923:decb:89b3 with SMTP id 6a1803df08f44-9245336f4b3mr72980596d6.22.1797554091755;
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm56914146d6.32.2026.12.17.16.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Date: Fri, 18 Dec 2026 03:34:49 +0300
Message-ID: <68dd59dfd04fb43c61d2d1ddfbaf9984.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?Q?P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
In-Reply-To: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
 <20261217164132-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 16:41:52 -0500, "Michael S. Tsirkin" <mst@redhat.com> wrote:
> And? What happens then?

Hi Michael,

The wrong offset reaches the VDUSE backend through VDUSE_IOTLB_GET_FD /
VDUSE_IOTLB_GET_FD2 and makes the backend access the wrong part of the same
backing file.

I reproduced this on an i386 kernel (7.4.0-rc7-00213-gf6d1bb828be5, same
tree with and without the fix) with a VDUSE block device and vhost-vdpa in
VA mode.  A tmpfs file contains 0xaa on page 0 and 0xbb at file offset
4 GiB; one 4 KiB page at file offset 4 GiB is mapped MAP_SHARED in the
vhost-vdpa owner (pgoff 0x100000) and registered with VHOST_IOTLB_UPDATE.
VDUSE_IOTLB_GET_FD then reports:

  before: offset 0x0, and mmap2() of the returned fd at that offset reads
          0xaa (page 0) instead of 0xbb (page at 4 GiB)
  after:  offset 0x100000000, and the same mmap2() reads 0xbb

I also mapped the returned fd MAP_SHARED with PROT_WRITE and wrote 0xcc at
the returned offset: before the fix the page at file offset 0 changed
(file low=0xcc, high=0xbb), while after the fix the page at file offset
4 GiB changed (file low=0xaa, high=0xcc).

vduse_domain_set_map() copies map_file->offset into the device IOTLB and
vduse_dev_iotlb_entry() returns it to userspace; this is the same mapping
documented for VDUSE backends in Documentation/userspace-api/vduse.rst
(iova_to_va()), where the returned fd is mapped at entry.offset.  A VDUSE
backend using the returned fd and offset therefore reads and writes the
wrong part of the backing file (4 GiB earlier in the backing file in this
test).  Both VHOST_IOTLB_UPDATE and VDUSE_IOTLB_GET_FD succeeded in both
runs.  Device reads from guest buffers can therefore silently fetch the
wrong data, and device writes can corrupt unrelated data in the file.
Eligible shared file-backed mappings whose VMA starts at a file offset of
4 GiB or more hit this in the 32-bit vhost-vdpa VA path (e.g. an owner
mapping a window into a larger shared RAM file).  Only 32-bit
kernels are affected.  I can send the small freestanding i386 reproducer
if useful.

Thanks,
Nikolai
