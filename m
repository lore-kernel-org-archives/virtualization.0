Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823380;
	b=0KXSTDSmRjyV/sK1lp2x6NFS3w3k2rGJEie7niJqRNPKQgJ90YWAaUGdSTPvsJrKiVzP
	 8XUlMjjLlt7LGo/RPirBNXMK/uNl1LCnAaw6afho8AHL3zZzzs6nJAfeB0m37maSAtca+
	 B018TBLezNaufdQL4E3tUjp/MFQQjhwnW23s+Y/zHfKbjKQzTQOtXsRHSYTkG+xP8wu9I
	 DcKNY6J7pfrxeMLljPcPGZrORuusxtfT1dWtKu5M7LB+K7l4iHlFVjo000iN7L0PHACko
	 IaQF+izTEd36wiJJ1f7u5zBxpMwsmezHBTD7nPanfWGjkn53eUNcDc/or3bSji/gUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TtbXuHhKeqHNwv6utelnQEWWvKkF7k8twVZdZdqrsDk=;
	b=kBzkytEl5P9GFoFkyPQD5ajowBVvjwsEJReS5Ti5mb/mWko2dhZE/NTe+YHaeAdNbA9e
	 moCig/uy/QGM0+teKZv4QNPt5AyKGV9uW69NXVi8WQTHiuOBQcS6OzAB9aZXAuoXmLAuq
	 gWObpw+ktyLSIVfVFBePR9ej6qWLRMxtJ5sMW+aZctyFahBk5KbhQd3/Lq82+yZ4AJqre
	 k/i1jg5vIfYuQ1P0SmGf3ldoMcTxEP4ie1AFsEkgGmVl+HAE7A3hdsecLfijY06gmUTjt
	 JwxE3y8A3T5n9HQPXUg45E/DdNuz3PNlA9m7Qqv7RoRh8MwyQsUcYuIVrpINXFMqQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUHLXjDO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C3C606A335
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUHLXjDO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009091F000DA;
	Mon, 21 Dec 2026 03:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797823380;
	bh=TtbXuHhKeqHNwv6utelnQEWWvKkF7k8twVZdZdqrsDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUHLXjDO/8LW9YOKKEOLJu+Jj4floEDedRisExh49fTSGCl2FaCzeVIFwl+OFCEb8
	 KsNZwYJr77B93lOFPjJ8pd4KgqTB8eWIZeXFJ64EI9L1QQTQvR0NaRXwrafpfmktTE
	 kDs67B+GjsV2dv1Gr15GKlDKE1i4iq5scGtBQyxD14PfG1rrSzPgPfmpjd/bYy8A1p
	 49rF6/Ge4zjJ6mdsc/f2ZzdSMOwx+/1UaHmM/PNr6viFx+ZiJfauLGJGV1Ce3TXIYp
	 E02XeYLo7Mgvfjkc+l3ZLIE+RD9UveUg9qw8Bz+FMtsrQvFbs81sfh62HXfUMVPpfF
	 tPDF/jhGJGGgg==
Message-ID: <sashiko-outbox-280903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] virtio: Do not trust the admin command result
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Widner" <jameswidner2@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 03:22:59 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("vfio/virtio: Clear the device state buffer before ea..."): 4
  potential issues (3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030809.2623=
255-1-jameswidner2@gmail.com
