Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085916;
	b=YCB2OSHq7drAuL63fE4YHdZhtvQpNpNVK98QyRhJbmchXv/l79P1CnskzMsj513KsUX/
	 H7B/+mdOM3KxwO1z9vfZ2gT1ODv4Kane5QKiv2itIg6IVcg5yrBvOpE9IyTbPiQEmo3xM
	 cyt2XF8cBke65LZBaby1bIfCDfZXMyVGZLTtL2XB8JFIyS7pJNyqCWu1DhLZUbvZnQnSA
	 1WxKU/H7lXPkHJpZU/Yiws1lPMZPMOU38w44F6xWag6vopJx0ue4p6hXNYuQ0FW0G87j/
	 LhwUFK0wKtYveIS9qqXuKZcpWc6+699JRIy6TvV3usl1AdJVbEvnAU08ZImk1ZX6LoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085916;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=y8o08bhA27qOcCzFC3rBIMUL5via/vmFzHZcywLYlBM=;
	b=Uxq5wHvyZqPmI00cJRhvG4kDsWgsRnjtB8/+jxqk/abL9q2FO91Dw4wbz5weLEcgLXW3
	 MdrMMi6JD1E3RmxptvrodcGUvnlzOktDBjvE+hHcK/4G1MWY/2b6zLjnEkMleD1ojUSty
	 ozgiYg9kAg9kZwoHcpfm57hQI2EalkOf6nEI5HVpji/SRptzuAlWqr53ysqiAlJhMTPSc
	 cv9hgV4PZg8emfznt/J1xBDz31YaPos/p/9Jk4h9XNIXA1UDiQbNGffkTUoMbngkDBYLT
	 Yj7hBQkt4ZoGxDvpYzrWvJFY96o7m/bteIl+fhyLQDb21OHU6qjspaQhVWYtygpaAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rke1YAwF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VfiL34zx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rke1YAwF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VfiL34zx;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93055606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 14:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93055606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rke1YAwF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VfiL34zx;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rke1YAwF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VfiL34zx
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 747B621DB8;
	Sat, 12 Dec 2026 14:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085913; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y8o08bhA27qOcCzFC3rBIMUL5via/vmFzHZcywLYlBM=;
	b=rke1YAwFYwhiJvtnER8rxZRk/NLlni3/3EkqRoeq8znOnKsCobY/joWtw6v6eoZnDKkuxa
	1gNZDSg7zqbSdLiPM+HXX7Y9EismCh0ah4Ft3hppseKhw/BVavlIBXBIBeHWN3/ayLUxN8
	imyz3prdm4Q81vjANzzPvYzW5iZRinc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085913;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y8o08bhA27qOcCzFC3rBIMUL5via/vmFzHZcywLYlBM=;
	b=VfiL34zxvwaZIQwNkWQiOE9vIOoZ41t7R93XoetSG0zcC6DfHK4FY41/O2ocmiga5Z2Aag
	/29xXg7SOAtqRTDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085913; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y8o08bhA27qOcCzFC3rBIMUL5via/vmFzHZcywLYlBM=;
	b=rke1YAwFYwhiJvtnER8rxZRk/NLlni3/3EkqRoeq8znOnKsCobY/joWtw6v6eoZnDKkuxa
	1gNZDSg7zqbSdLiPM+HXX7Y9EismCh0ah4Ft3hppseKhw/BVavlIBXBIBeHWN3/ayLUxN8
	imyz3prdm4Q81vjANzzPvYzW5iZRinc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085913;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=y8o08bhA27qOcCzFC3rBIMUL5via/vmFzHZcywLYlBM=;
	b=VfiL34zxvwaZIQwNkWQiOE9vIOoZ41t7R93XoetSG0zcC6DfHK4FY41/O2ocmiga5Z2Aag
	/29xXg7SOAtqRTDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CD384134C1;
	Sat, 12 Dec 2026 14:31:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3yi4J9haHWu4UwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:31:52 +0000
Date: Sat, 12 Dec 2026 15:31:52 +0100
Message-ID: <877bhewox3.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 06/11] ALSA: virtio: Constrain period_bytes to integer and bounds-check message index
In-Reply-To: <20261211130835.3757133-7-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
	<20261211130835.3757133-7-lee@kernel.org>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri, 11 Dec 2026 14:07:15 +0100,
Lee Jones wrote:
> 
> For 4-bit formats such as SNDRV_PCM_FORMAT_IMA_ADPCM, constraining only
> SNDRV_PCM_HW_PARAM_PERIODS allows a fractional period byte size where
> buffer_bytes exceeds periods * period_bytes, causing
> virtsnd_pcm_msg_send() to index past vss->msgs[vss->nmsgs - 1].
> 
> Add an integer constraint on SNDRV_PCM_HW_PARAM_PERIOD_BYTES in
> virtsnd_pcm_open(), and guard against !vss->msgs or end >= vss->nmsgs
> in virtsnd_pcm_msg_send().
> 
> Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> Closes: https://sashiko.dev/#/bug/linux-55523690-71ca-44ff-a615-2ac0d215ba22
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I believe this could be rather a common constraint in ALSA core.
No one wants sub-byte period size.


thanks,

Takashi
